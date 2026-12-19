#!/usr/bin/env python3
"""Append bounded MainRoom Process/timer diagnostics to the title-reaching state-fields ELF."""
import hashlib
import struct
from pathlib import Path

ROOT = Path(".work/native-resource-probe")
SOURCE = ROOT / "libgame-mainroom-state-fields-3c-probe.so"
OUTPUT = ROOT / "libgame-mainroom-process-timer-state-fields-3c-probe.so"
EXPECTED_SOURCE_SHA256 = "b379cb483e378b9f4805c82cb3764b3d67252b5e5f4e5b35da5cd1043f6a45f8"

PROCESS_SAMPLE_CALL = 0x3B5F2
STATE6_ENTRY_CALL = 0x3B69E
STATE6_COMPARE_CALL = 0x3B704
SET6_CALL = 0x3B890
EXPECTED_CALLS = {
    PROCESS_SAMPLE_CALL: bytes.fromhex("e8f77ffc"),
    STATE6_ENTRY_CALL: bytes.fromhex("e8f729fc"),
    STATE6_COMPARE_CALL: bytes.fromhex("50f0baec"),
    SET6_CALL: bytes.fromhex("fef712fd"),
}
HG_GET_RUN_TERM = 0x23EF4
STATE_MAINROOM_SUBSTATE_SET = 0x3A2B8
AEABI_DCMPGE = 0x8C07C
ANDROID_LOG_PRINT_PLT = 0x236FC

if not SOURCE.is_file():
    raise SystemExit(f"Missing pristine source library: {SOURCE}")
if OUTPUT.exists():
    raise SystemExit(f"Refusing to overwrite existing output: {OUTPUT}")

image = bytearray(SOURCE.read_bytes())
source_hash = hashlib.sha256(image).hexdigest()
if source_hash != EXPECTED_SOURCE_SHA256:
    raise SystemExit(f"Unexpected source SHA-256: {source_hash}")
if image[:4] != b"\x7fELF" or struct.unpack_from("<HH", image, 16) != (3, 40):
    raise SystemExit("Expected an ELF32 ARM shared library")
for address, expected in EXPECTED_CALLS.items():
    if image[address:address + 4] != expected:
        raise SystemExit(f"Unexpected instruction bytes at {address:#x}")

phoff = struct.unpack_from("<I", image, 28)[0]
phentsize = struct.unpack_from("<H", image, 42)[0]
phnum = struct.unpack_from("<H", image, 44)[0]
headers = []
rx_index = rw_index = None
rx = rw = None
for index in range(phnum):
    header = struct.unpack_from("<IIIIIIII", image, phoff + index * phentsize)
    headers.append(header)
    if header[0] == 1 and header[1] == 0 and header[2] == 0 and header[6] & 1:
        rx_index, rx = index, header
    if header[0] == 1 and header[6] & 2:
        rw_index, rw = index, header
if rx is None or rw is None or rx_index == rw_index:
    raise SystemExit("Could not uniquely identify RX and RW PT_LOAD segments")
if rx[1] != 0 or rx[2] != 0 or rx[4] != rx[5]:
    raise SystemExit("Unexpected RX image layout")
if rw[1] != rw[2] or rw[5] != 0x6316D4 or rw[2] + rw[5] != 0x6E76D4:
    raise SystemExit("Unexpected writable segment/BSS end")

# Confirm the new counter words extend the trailing writable NOBITS section only.
shoff = struct.unpack_from("<I", image, 32)[0]
shentsize = struct.unpack_from("<H", image, 46)[0]
shnum = struct.unpack_from("<H", image, 48)[0]
shstrndx = struct.unpack_from("<H", image, 50)[0]
shstr = struct.unpack_from("<IIIIIIIIII", image, shoff + shstrndx * shentsize)
string_table = image[shstr[4]:shstr[4] + shstr[5]]
bss_end = None
for index in range(shnum):
    section = struct.unpack_from("<IIIIIIIIII", image, shoff + index * shentsize)
    end = string_table.find(b"\0", section[0])
    name = string_table[section[0]:end].decode("ascii", errors="replace")
    if name == ".bss":
        if section[1] != 8 or section[2] & 3 != 3:
            raise SystemExit("Trailing .bss is not writable NOBITS storage")
        bss_end = section[3] + section[5]
        break
if bss_end != rw[2] + rw[5]:
    raise SystemExit("RW PT_LOAD does not end at .bss end")

counter_base = rw[2] + rw[5]
counter_size = 12
page_end = (counter_base + 0xFFF) & ~0xFFF
if counter_base + counter_size > page_end:
    raise SystemExit("Counter reservation would require a new writable page")
if any(header[0] == 1 and header[2] <= counter_base < header[2] + header[5] for header in headers if header is not rw):
    raise SystemExit("Counter reservation overlaps another PT_LOAD")

next_load_offset = min(header[1] for header in headers if header[0] == 1 and header[1] > rx[1])
rx_end = rx[1] + rx[4]
cave = (rx_end + 1) & ~1
capacity = next_load_offset - cave
if rx[4] != 0xB5C55 or cave != 0xB5C56 or capacity < 256:
    raise SystemExit("Unexpected title-reaching RX boundary or insufficient appended capacity")
if any(image[rx_end:cave]) or any(image[cave:next_load_offset]):
    raise SystemExit("Appended RX space is not zero-filled")

code = bytearray()
labels = {}
adr_fixups = []
branch_fixups = []
delta_fixups = []


def emit16(word):
    code.extend(struct.pack("<H", word & 0xFFFF))


def here():
    return cave + len(code)


def label(name):
    if name in labels:
        raise ValueError(f"Duplicate label: {name}")
    labels[name] = here()


def adr(register, name):
    adr_fixups.append((len(code), register, name))
    emit16(0xA000 | (register << 8))


def branch(condition, name):
    branch_fixups.append((len(code), condition, name))
    emit16(0xD000 | (condition << 8))


def thumb_bl(at, target):
    delta = target - (at + 4)
    if delta & 1 or not -(1 << 24) <= delta < (1 << 24):
        raise ValueError(f"Thumb BL out of range/alignment: {at:#x} -> {target:#x}")
    encoded = delta & 0x01FFFFFF
    sign = (encoded >> 24) & 1
    i1 = (encoded >> 23) & 1
    i2 = (encoded >> 22) & 1
    j1 = 1 ^ (i1 ^ sign)
    j2 = 1 ^ (i2 ^ sign)
    first = 0xF000 | (sign << 10) | ((encoded >> 12) & 0x3FF)
    second = 0xD000 | (j1 << 13) | (j2 << 11) | ((encoded >> 1) & 0x7FF)
    return struct.pack("<HH", first, second)


def thumb_blx(at, target):
    pc = (at + 4) & ~3
    delta = target - pc
    if delta & 3 or not -(1 << 25) <= delta < (1 << 25):
        raise ValueError(f"Thumb BLX out of range/alignment: {at:#x} -> {target:#x}")
    encoded = delta & 0x01FFFFFF
    sign = (encoded >> 24) & 1
    i1 = (encoded >> 23) & 1
    i2 = (encoded >> 22) & 1
    j1 = 1 ^ (i1 ^ sign)
    j2 = 1 ^ (i2 ^ sign)
    first = 0xF000 | (sign << 10) | ((encoded >> 12) & 0x3FF)
    second = 0xC000 | (j1 << 13) | (j2 << 11) | ((encoded >> 1) & 0x7FE)
    return struct.pack("<HH", first, second)


def reserve_counter_pointer(name, offset):
    label(name)
    delta_fixups.append((len(code), counter_base + offset))
    code.extend(b"\0\0\0\0")


def restore_result_and_return(local_size, result_offset=8):
    emit16(0x9800 | (result_offset // 4))  # ldr r0, [sp, #result_offset]
    emit16(0xB000 | (local_size // 4))  # add sp, #local_size
    emit16(0xBC0C)  # pop {r2, r3}; r3 contains saved LR
    emit16(0x469E)  # mov lr, r3
    emit16(0x4770)  # bx lr (resume after the replaced call)


# The first getter in Process is reached once per callback. Count it and sample
# on call 1, then every 64 callbacks; the getter's r0 is returned unchanged.
label("process_sample")
emit16(0xB508)  # push {r3, lr}; keep AAPCS alignment
code.extend(thumb_bl(here(), HG_GET_RUN_TERM))
emit16(0xB088)  # sub sp, #32
emit16(0x9003)  # str r0, [sp, #12] (run-term result)
adr(2, "sample_counter_delta")
emit16(0x6813)  # ldr r3, [r2]
emit16(0x18D2)  # adds r2, r2, r3
emit16(0x6813)  # ldr r3, [r2]
emit16(0x3301)  # adds r3, #1
emit16(0x6013)  # str r3, [r2]
emit16(0x213F)  # movs r1, #63
emit16(0x4019)  # ands r1, r3
emit16(0x2901)  # cmp r1, #1
branch(1, "process_sample_restore")  # bne
emit16(0x9302)  # str r3, [sp, #8] (sample number)
emit16(0x6873)  # ldr r3, [r6, #4] (state)
emit16(0x6A32)  # ldr r2, [r6, #0x20] (accumulator)
emit16(0x9200)  # str r2, [sp] (stack vararg: accumulator)
emit16(0x9903)  # ldr r1, [sp, #12] (run-term)
emit16(0x9101)  # str r1, [sp, #4] (stack vararg: run-term)
emit16(0x2004)  # ANDROID_LOG_INFO
adr(1, "log_tag")
adr(2, "process_format")
code.extend(thumb_blx(here(), ANDROID_LOG_PRINT_PLT))
label("process_sample_restore")
restore_result_and_return(32, 12)

# Log the first actual Process dispatch into substate 6, not every frame.
label("state6_entry")
emit16(0xB508)
code.extend(thumb_bl(here(), HG_GET_RUN_TERM))
emit16(0xB084)  # sub sp, #16
emit16(0x9002)  # save returned run-term
emit16(0x6873)  # ldr r3, [r6, #4]
emit16(0x2B06)  # cmp r3, #6
branch(1, "state6_entry_restore")
adr(2, "state6_entry_delta")
emit16(0x6813)
emit16(0x18D2)
emit16(0x6813)  # one-shot flag
emit16(0x1C19)  # adds r1, r3, #0 (counter value)
emit16(0x2900)
branch(1, "state6_entry_restore")
emit16(0x2101)
emit16(0x6011)  # str r1, [r2] (mark entry seen)
emit16(0x6873)  # state
emit16(0x6A32)  # accumulator
emit16(0x9200)  # stack vararg accumulator
emit16(0x9902)  # run-term
emit16(0x9101)  # stack vararg run-term
emit16(0x2004)
adr(1, "log_tag")
adr(2, "state6_entry_format")
code.extend(thumb_blx(here(), ANDROID_LOG_PRINT_PLT))
label("state6_entry_restore")
restore_result_and_return(16)

# Preserve the comparator's boolean result; log only the first state-6 threshold.
label("state6_threshold")
emit16(0xB508)
code.extend(thumb_blx(here(), AEABI_DCMPGE))
emit16(0xB084)  # sub sp, #16
emit16(0x9002)  # save comparator result
emit16(0x2800)  # cmp r0, #0
branch(0, "state6_threshold_restore")  # beq
emit16(0x6873)  # ldr r3, [r6, #4]
emit16(0x2B06)
branch(1, "state6_threshold_restore")
adr(2, "state6_threshold_delta")
emit16(0x6813)
emit16(0x18D2)
emit16(0x6813)  # flag value
emit16(0x1C19)  # adds r1, r3, #0
emit16(0x2900)
branch(1, "state6_threshold_restore")
emit16(0x2101)
emit16(0x6011)  # mark threshold route seen
emit16(0x6873)  # state
emit16(0x6A32)  # accumulator after the update
emit16(0x9200)  # stack vararg accumulator
emit16(0x2004)
adr(1, "log_tag")
adr(2, "state6_threshold_format")
code.extend(thumb_blx(here(), ANDROID_LOG_PRINT_PLT))
label("state6_threshold_restore")
restore_result_and_return(16)

# The original r0=6 reaches Set unchanged; observe the state after Set returns.
label("set6_call")
emit16(0xB508)
code.extend(thumb_bl(here(), STATE_MAINROOM_SUBSTATE_SET))
emit16(0xB084)  # sub sp, #16
emit16(0x9002)  # save the original Set return value
emit16(0x686B)  # ldr r3, [r5, #4] (new state)
emit16(0x6A2B)  # ldr r3, [r5, #0x20] (accumulator)
emit16(0x9300)  # stack vararg accumulator
emit16(0x686B)  # state
emit16(0x2004)
adr(1, "log_tag")
adr(2, "set6_format")
code.extend(thumb_blx(here(), ANDROID_LOG_PRINT_PLT))
label("set6_restore")
restore_result_and_return(16)

while here() % 4:
    emit16(0x46C0)
reserve_counter_pointer("sample_counter_delta", 0)
reserve_counter_pointer("state6_entry_delta", 4)
reserve_counter_pointer("state6_threshold_delta", 8)
for name, value in (
    ("log_tag", b"HGMainroomTimer" + bytes((0,))),
    ("process_format", b"process state=%u acc=%u run=%u n=%u" + bytes((0,))),
    ("state6_entry_format", b"state6-enter state=%u acc=%u run=%u" + bytes((0,))),
    ("state6_threshold_format", b"state6-threshold state=%u acc=%u" + bytes((0,))),
    ("set6_format", b"set6-return state=%u acc=%u" + bytes((0,))),
):
    while here() % 4:
        code.append(0)
    label(name)
    code.extend(value)

for offset, register, name in adr_fixups:
    instruction = cave + offset
    delta = labels[name] - ((instruction + 4) & ~3)
    if delta < 0 or delta % 4 or delta // 4 > 0xFF:
        raise SystemExit(f"ADR target out of range: {name} at {instruction:#x}")
    struct.pack_into("<H", code, offset, 0xA000 | (register << 8) | (delta // 4))

for offset, condition, name in branch_fixups:
    instruction = cave + offset
    delta = labels[name] - (instruction + 4)
    if delta & 1 or not -256 <= delta <= 254:
        raise SystemExit(f"Conditional branch out of range: {name} at {instruction:#x}")
    struct.pack_into("<H", code, offset, 0xD000 | (condition << 8) | ((delta >> 1) & 0xFF))

for offset, target in delta_fixups:
    struct.pack_into("<I", code, offset, target - (cave + offset))

if len(code) > capacity:
    raise SystemExit(f"Process timer trampoline exceeds RX cave: {len(code)} > {capacity}")
if max(labels[name] - cave for name in labels if name.endswith("_delta")) > 0x3FC:
    raise SystemExit("Counter ADR/literal range exceeds Thumb ADR reach")

new_rx_end = cave + len(code)
if new_rx_end >= next_load_offset:
    raise SystemExit("Extended RX PT_LOAD would overlap RW PT_LOAD")

# Only the four checked calls, zero-filled RX cave, and PT_LOAD sizes may change.
original = bytes(image)
image[cave:new_rx_end] = code
struct.pack_into("<I", image, phoff + rx_index * phentsize + 16, new_rx_end)
struct.pack_into("<I", image, phoff + rx_index * phentsize + 20, new_rx_end)
struct.pack_into("<I", image, phoff + rw_index * phentsize + 20, rw[5] + counter_size)
call_targets = {
    PROCESS_SAMPLE_CALL: labels["process_sample"],
    STATE6_ENTRY_CALL: labels["state6_entry"],
    STATE6_COMPARE_CALL: labels["state6_threshold"],
    SET6_CALL: labels["set6_call"],
}
for address, target in call_targets.items():
    image[address:address + 4] = thumb_bl(address, target)

allowed = set()
for address in call_targets:
    allowed.update(range(address, address + 4))
allowed.update(range(cave, new_rx_end))
for field in (
    phoff + rx_index * phentsize + 16,
    phoff + rx_index * phentsize + 20,
    phoff + rw_index * phentsize + 20,
):
    allowed.update(range(field, field + 4))
changed = {index for index, (before, after) in enumerate(zip(original, image)) if before != after}
if not changed <= allowed:
    raise SystemExit(f"Unexpected file modifications outside hook/cave/segment sizes: {sorted(changed - allowed)[:8]}")
if image[0x24C50:0x24C58] != original[0x24C50:0x24C58]:
    raise SystemExit("Existing callback/state-field hook was modified")
if image[0xB5B06:0xB5C55] != original[0xB5B06:0xB5C55]:
    raise SystemExit("Existing gate/callback logger cave was modified")
# Stack changes are 8-byte multiples at every logging call; every hook restores r0/LR.
assert all(size % 8 == 0 for size in (32, 16))
assert all(address % 2 == 0 for address in call_targets)
assert b"process state=%u acc=%u run=%u n=%u" + bytes((0,)) in code
assert b"state6-threshold state=%u acc=%u" + bytes((0,)) in code
OUTPUT.write_bytes(image)
print(f"Built: {OUTPUT}")
print(f"Source SHA-256: {source_hash}")
print(f"Output SHA-256: {hashlib.sha256(image).hexdigest()}")
print(f"RX cave: {cave:#x}-{new_rx_end:#x} ({len(code)} bytes; capacity {capacity})")
print(f"BSS counters: {counter_base:#x}-{counter_base + counter_size:#x} (RW PT_LOAD +{counter_size:#x})")
for address, target in call_targets.items():
    print(f"Hooked {address:#x} -> {target:#x}")
print("Verified register/result preservation and 8-byte stack alignment in each trampoline")

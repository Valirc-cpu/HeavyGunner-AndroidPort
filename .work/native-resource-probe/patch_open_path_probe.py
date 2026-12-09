#!/usr/bin/env python3
"""Add a diagnostic wrapper around File::Open's open@plt callsite."""
from pathlib import Path
import struct

ROOT = Path(".work/native-resource-probe")
SOURCE = ROOT / "libgame-loadimage-probe.so"
OUTPUT = ROOT / "libgame-open-probe.so"
CAVE = 0xA8030
CAVE_CAPACITY = 0xC0
CALLSITE = 0x6F79E
OPEN_PLT = 0x23450
ANDROID_LOG_PRINT_PLT = 0x236FC
EXPECTED_CALL = bytes.fromhex("b3f758ee")

image = bytearray(SOURCE.read_bytes())
if image[CALLSITE:CALLSITE + 4] != EXPECTED_CALL:
    raise SystemExit("Unexpected File::Open call bytes; refusing to patch")
if any(image[CAVE:CAVE + CAVE_CAPACITY]):
    raise SystemExit("Selected executable cave is not empty")

code = bytearray()
labels = {}
branch_fixups = []
adr_fixups = []


def emit_arm(word):
    code.extend(struct.pack("<I", word))


def here():
    return CAVE + len(code)


def label(name):
    labels[name] = here()


def branch(target):
    branch_fixups.append((len(code), target))
    emit_arm(0xEB000000)


def thumb_blx(at, target):
    pc = (at + 4) & ~3
    displacement = target - pc
    if displacement & 3 or not -(1 << 25) <= displacement < (1 << 25):
        raise ValueError(f"Thumb BLX out of range/alignment: {at:#x} -> {target:#x}")
    encoded = displacement & 0x01FFFFFF
    s = (encoded >> 24) & 1
    i1 = (encoded >> 23) & 1
    i2 = (encoded >> 22) & 1
    j1 = 1 ^ (i1 ^ s)
    j2 = 1 ^ (i2 ^ s)
    first = 0xF000 | (s << 10) | ((encoded >> 12) & 0x3FF)
    second = 0xC000 | (j1 << 13) | (j2 << 11) | ((encoded >> 1) & 0x7FE)
    return struct.pack("<HH", first, second)


# Preserve callee-saved registers, caller stack arguments and return address.
emit_arm(0xE92D4070)  # push {r4, r5, r6, lr}
emit_arm(0xE1A04000)  # mov r4, r0 (path)
emit_arm(0xE1A05001)  # mov r5, r1 (flags)
emit_arm(0xE59D6010)  # ldr r6, [sp, #16] (original third argument)
emit_arm(0xE24DD008)  # sub sp, sp, #8
emit_arm(0xE58D5000)  # str r5, [sp] (fifth variadic argument)
emit_arm(0xE3A00004)  # mov r0, #ANDROID_LOG_INFO
adr_fixups.append((len(code), 1, "tag"))
emit_arm(0xE28F1000)  # add r1, pc, #tag_delta
adr_fixups.append((len(code), 2, "format"))
emit_arm(0xE28F2000)  # add r2, pc, #format_delta
emit_arm(0xE1A03004)  # mov r3, r4 (path)
branch(ANDROID_LOG_PRINT_PLT)
emit_arm(0xE58D6000)  # str r6, [sp] (forward original third argument)
emit_arm(0xE1A00004)  # mov r0, r4 (path)
emit_arm(0xE1A01005)  # mov r1, r5 (flags)
branch(OPEN_PLT)       # call the original open@plt
emit_arm(0xE1A06000)  # mov r6, r0 (open result)
emit_arm(0xE58D5000)  # str r5, [sp] (fifth variadic argument)
emit_arm(0xE58D6004)  # str r6, [sp, #4] (sixth variadic argument)
emit_arm(0xE3A00004)  # mov r0, #ANDROID_LOG_INFO
adr_fixups.append((len(code), 1, "tag"))
emit_arm(0xE28F1000)  # add r1, pc, #tag_delta
adr_fixups.append((len(code), 2, "result_format"))
emit_arm(0xE28F2000)  # add r2, pc, #result_format_delta
emit_arm(0xE1A03004)  # mov r3, r4 (path)
branch(ANDROID_LOG_PRINT_PLT)
emit_arm(0xE1A00006)  # mov r0, r6 (original open result)
emit_arm(0xE28DD008)  # add sp, sp, #8
emit_arm(0xE8BD8070)  # pop {r4, r5, r6, pc}

while here() % 4:
    code.append(0)
label("tag")
code.extend(b"HGOpenProbe\0")
while here() % 4:
    code.append(0)
label("format")
code.extend(b"open path=%s flags=%x\0")
while here() % 4:
    code.append(0)
label("result_format")
code.extend(b"open result path=%s flags=%x ret=%d\0")

for offset, target in branch_fixups:
    instruction = CAVE + offset
    displacement = target - (instruction + 8)
    if displacement & 3 or not -(1 << 25) <= displacement < (1 << 25):
        raise ValueError(f"ARM BL out of range/alignment: {instruction:#x} -> {target:#x}")
    struct.pack_into("<I", code, offset, 0xEB000000 | ((displacement >> 2) & 0xFFFFFF))

for offset, register, target_name in adr_fixups:
    instruction = CAVE + offset
    displacement = labels[target_name] - (instruction + 8)
    if not 0 <= displacement <= 0xFF:
        raise ValueError(f"PC-relative string address out of range: {target_name} from {instruction:#x}")
    struct.pack_into("<I", code, offset, 0xE28F0000 | (register << 12) | displacement)

if len(code) > CAVE_CAPACITY:
    raise SystemExit(f"Probe exceeds selected cave: {len(code)} > {CAVE_CAPACITY}")

image[CAVE:CAVE + len(code)] = code
image[CALLSITE:CALLSITE + 4] = thumb_blx(CALLSITE, CAVE)

# Decode the patched call to ensure it enters the ARM-state trampoline.
h1, h2 = struct.unpack_from("<HH", image, CALLSITE)
s = (h1 >> 10) & 1
i1 = 1 ^ (((h2 >> 13) & 1) ^ s)
i2 = 1 ^ (((h2 >> 11) & 1) ^ s)
encoded = (s << 24) | (i1 << 23) | (i2 << 22) | ((h1 & 0x3FF) << 12) | ((h2 & 0x7FE) << 1)
displacement = encoded - (1 << 25) if encoded & (1 << 24) else encoded
if ((CALLSITE + 4) & ~3) + displacement != CAVE:
    raise SystemExit("Patched Thumb BLX does not resolve to the trampoline")

OUTPUT.write_bytes(image)
print(f"Patched combined native probe: {OUTPUT}")
print(f"ARM trampoline range: {CAVE:#x}-{CAVE + len(code):#x}")
print(f"Replaced open call at {CALLSITE:#x}: {EXPECTED_CALL.hex()} -> {image[CALLSITE:CALLSITE + 4].hex()}")

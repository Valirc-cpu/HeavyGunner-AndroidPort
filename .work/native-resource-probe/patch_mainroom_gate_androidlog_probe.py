#!/usr/bin/env python3
"""Instrument the native CLET dispatch gate with validated Android logging.

The trampoline replaces only handleCletEvent's HG_POPUP_CONFIRM2_GetFlag call.
It logs the event arguments and gate state through __android_log_print, then
returns the original popup flag to the unmodified dispatch code.
"""
import hashlib
import struct
from pathlib import Path

ROOT = Path(".work/native-resource-probe")
SOURCE = ROOT / "libgame-clean-tm-jni-probe.so"
OUTPUT = ROOT / "libgame-mainroom-gate-androidlog-probe.so"
EXPECTED_SOURCE_SHA256 = "dd9db9bd5658585934ec18cea42adfcfe3d405b74838894b3a177c566b689fec"
CALLSITE = 0x24C3E
CALLSITE_EXPECTED = bytes.fromhex("11f033f9")
ANDROID_LOG_PRINT_PLT = 0x236FC
POPUP_GET_FLAG = 0x35EA8

if not SOURCE.is_file():
    raise SystemExit(f"Expected JNI/timer library is missing: {SOURCE}")
if OUTPUT.exists():
    raise SystemExit(f"Refusing to overwrite existing output: {OUTPUT}")

image = bytearray(SOURCE.read_bytes())
source_hash = hashlib.sha256(image).hexdigest()
if source_hash != EXPECTED_SOURCE_SHA256:
    raise SystemExit(f"Unexpected source library SHA-256: {source_hash}")
if image[:4] != b"\x7fELF" or struct.unpack_from("<H", image, 18)[0] != 40:
    raise SystemExit("Input is not an ARM ELF; refusing to patch")
if image[CALLSITE:CALLSITE + 4] != CALLSITE_EXPECTED:
    raise SystemExit("Unexpected handleCletEvent gate callsite; refusing to patch")

phoff = struct.unpack_from("<I", image, 28)[0]
phentsize = struct.unpack_from("<H", image, 42)[0]
phnum = struct.unpack_from("<H", image, 44)[0]
rx_index = None
rx_header = None
load_headers = []
for index in range(phnum):
    header = struct.unpack_from("<IIIIIIII", image, phoff + index * phentsize)
    if header[0] == 1:
        load_headers.append((index, header))
        if header[1] == 0 and header[2] == 0 and header[6] & 1:
            rx_index = index
            rx_header = header
if rx_index is None or rx_header is None:
    raise SystemExit("Could not identify the base executable PT_LOAD segment")
next_load_offset = min(header[1] for _, header in load_headers if header[1] > rx_header[1])
cave = rx_header[4]
capacity = next_load_offset - cave
if capacity < 128 or any(image[cave:cave + capacity]):
    raise SystemExit("RX-to-next-segment gap is not sufficiently large and zero-filled")

code = bytearray()
labels = {}
branch_fixups = []
adr_fixups = []


def emit16(word):
    code.extend(struct.pack("<H", word & 0xFFFF))


def here():
    return cave + len(code)


def label(name):
    if name in labels:
        raise ValueError(f"Duplicate label: {name}")
    labels[name] = here()


def branch_eq(name):
    branch_fixups.append((len(code), name, True))
    emit16(0xD000)


def branch(name):
    branch_fixups.append((len(code), name, False))
    emit16(0xE000)


def adr(register, name):
    adr_fixups.append((len(code), register, name))
    emit16(0xA000 | (register << 8))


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


# push {r4,r5,lr} plus four bytes keeps the incoming 8-byte alignment.
emit16(0xB530)
emit16(0xB081)

# Log the converted CLET event and both arguments before the popup/state gate.
emit16(0x2004)  # ANDROID_LOG_INFO
adr(1, "tag")
adr(2, "event_format")
emit16(0x462B)  # mov r3, r5 (event type)
emit16(0xB082)  # reserve aligned stack varargs
emit16(0x9600)  # str r6, [sp] (argument 2)
emit16(0x9701)  # str r7, [sp, #4] (argument 3)
code.extend(thumb_blx(here(), ANDROID_LOG_PRINT_PLT))
emit16(0xB002)  # restore stack

# Preserve and return the real popup flag from the native getter.
code.extend(thumb_bl(here(), POPUP_GET_FLAG))
emit16(0x9000)  # str r0, [sp]
emit16(0x2801)  # cmp r0, #1
branch_eq("callback_skipped")

# handleCletEvent's r4 is the GOT base; appStateBox is at GOT offset 0x9dc.
emit16(0x229D)  # movs r2, #0x9d
emit16(0x0112)  # lsls r2, r2, #4
emit16(0x320C)  # adds r2, #0x0c
emit16(0x58A3)  # ldr r3, [r4, r2]
emit16(0x2B00)  # cmp r3, #0
branch_eq("callback_skipped")
emit16(0x685A)  # ldr r2, [r3, #4] (STATEBOX callback)
branch("log_gate")

label("callback_skipped")
emit16(0x2200)  # movs r2, #0
emit16(0x2300)  # movs r3, #0 (state box not inspected on this path)

label("log_gate")
# Pass popup in r3 and STATEBOX/callback as stack varargs to __android_log_print.
emit16(0xB082)  # reserve two aligned varargs
emit16(0x9300)  # str r3, [sp] (STATEBOX)
emit16(0x9201)  # str r2, [sp, #4] (STATEBOX + 4 callback)
emit16(0x9B02)  # ldr r3, [sp, #8] (original popup flag)
emit16(0x2004)  # ANDROID_LOG_INFO
adr(1, "tag")
adr(2, "gate_format")
code.extend(thumb_blx(here(), ANDROID_LOG_PRINT_PLT))
emit16(0x9802)  # ldr r0, [sp, #8] (return original popup flag)
emit16(0xB002)  # restore stack varargs
emit16(0xB001)  # add sp, #4
emit16(0xBD30)  # pop {r4, r5, pc}

while here() % 4:
    emit16(0x46C0)
label("tag")
code.extend(b"HGGateAndroidLog\0")
while here() % 4:
    code.append(0)
label("event_format")
code.extend(b"handleCletEvent type=%08x arg2=%d arg3=%d\0")
while here() % 4:
    code.append(0)
label("gate_format")
code.extend(b"popup=%d statebox=%p callback=%p\0")

for offset, register, name in adr_fixups:
    instruction = cave + offset
    delta = labels[name] - ((instruction + 4) & ~3)
    if delta < 0 or delta % 4 or delta // 4 > 0xFF:
        raise ValueError(f"ADR target out of range: {name}")
    struct.pack_into("<H", code, offset, 0xA000 | (register << 8) | (delta // 4))

for offset, name, conditional in branch_fixups:
    instruction = cave + offset
    delta = labels[name] - (instruction + 4)
    if delta & 1:
        raise ValueError(f"Unaligned branch target: {name}")
    if conditional:
        if not -256 <= delta < 256:
            raise ValueError(f"Conditional branch out of range: {name}")
        word = 0xD000 | ((delta >> 1) & 0xFF)
    else:
        if not -2048 <= delta < 2048:
            raise ValueError(f"Branch out of range: {name}")
        word = 0xE000 | ((delta >> 1) & 0x7FF)
    struct.pack_into("<H", code, offset, word)

if len(code) > capacity:
    raise SystemExit(f"Diagnostic trampoline exceeds verified RX gap: {len(code)} > {capacity}")

image[cave:cave + len(code)] = code
new_segment_size = cave + len(code)
if new_segment_size >= next_load_offset:
    raise SystemExit("Extended executable segment would overlap the next PT_LOAD")
struct.pack_into("<I", image, phoff + rx_index * phentsize + 16, new_segment_size)
struct.pack_into("<I", image, phoff + rx_index * phentsize + 20, new_segment_size)
image[CALLSITE:CALLSITE + 4] = thumb_bl(CALLSITE, cave)

OUTPUT.write_bytes(image)
print(f"Built isolated native gate probe library: {OUTPUT}")
print(f"Source SHA-256: {source_hash}")
print(f"Output SHA-256: {hashlib.sha256(image).hexdigest()}")
print(f"Trampoline: {cave:#x}-{new_segment_size:#x} ({len(code)} bytes)")
print(f"Wrapped only handleCletEvent gate call at {CALLSITE:#x}; original popup getter is preserved")

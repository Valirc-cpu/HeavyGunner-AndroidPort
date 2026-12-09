#!/usr/bin/env python3
"""Log the size written by CS_knlGetResourceID without changing its result."""
from pathlib import Path
import struct

ROOT = Path(".work/native-resource-probe")
SOURCE = ROOT / "libgame-open-probe.so"
OUTPUT = ROOT / "libgame-resource-size-probe.so"
CAVE = 0xA826E
CAVE_CAPACITY = 0x7E
CALLSITE = 0x23F18
RESOURCE_ID = 0x6B3CC
ANDROID_LOG_PRINT_PLT = 0x236FC
EXPECTED_CALL = bytes.fromhex("47f058fa")

image = bytearray(SOURCE.read_bytes())
if image[CALLSITE:CALLSITE + 4] != EXPECTED_CALL:
    raise SystemExit("Unexpected LoadFile resource lookup call; refusing to patch")
if any(image[CAVE:CAVE + CAVE_CAPACITY]):
    raise SystemExit("Selected executable cave is not empty")

code = bytearray()
labels = {}
branches = []
adrs = []


def emit16(word):
    code.extend(struct.pack("<H", word & 0xFFFF))


def here():
    return CAVE + len(code)


def label(name):
    labels[name] = here()


def thumb_bl(at, target):
    delta = target - (at + 4)
    if delta & 1 or not -(1 << 22) <= delta < (1 << 22):
        raise ValueError(f"Thumb BL out of range/alignment: {at:#x} -> {target:#x}")
    encoded = delta & 0x7FFFFF
    return struct.pack("<HH", 0xF000 | ((encoded >> 12) & 0x7FF), 0xF800 | ((encoded >> 1) & 0x7FF))


def thumb_blx(at, target):
    pc = (at + 4) & ~3
    delta = target - pc
    if delta & 3 or not -(1 << 25) <= delta < (1 << 25):
        raise ValueError(f"Thumb BLX out of range/alignment: {at:#x} -> {target:#x}")
    encoded = delta & 0x01FFFFFF
    s = (encoded >> 24) & 1
    i1 = (encoded >> 23) & 1
    i2 = (encoded >> 22) & 1
    j1 = 1 ^ (i1 ^ s)
    j2 = 1 ^ (i2 ^ s)
    first = 0xF000 | (s << 10) | ((encoded >> 12) & 0x3FF)
    second = 0xC000 | (j1 << 13) | (j2 << 11) | ((encoded >> 1) & 0x7FE)
    return struct.pack("<HH", first, second)


def branch(target, arm_state=False):
    branches.append((len(code), target, arm_state))
    code.extend(b"\0\0\0\0")


def adr(register, target_name):
    adrs.append((len(code), register, target_name))
    emit16(0xA000 | (register << 8))


# The original routine receives the same r0/r1 pair and its return is preserved.
emit16(0xB570)                 # push {r4, r5, r6, lr}
emit16(0x4604)                 # mov r4, r0
emit16(0x460D)                 # mov r5, r1 (size pointer)
branch(RESOURCE_ID)
emit16(0x4606)                 # mov r6, r0 (original resource ID)
emit16(0x682B)                 # ldr r3, [r5, #0] (size output)
emit16(0x2004)                 # movs r0, #ANDROID_LOG_INFO
adr(1, "tag")
adr(2, "format")
branch(ANDROID_LOG_PRINT_PLT, arm_state=True)
emit16(0x1C30)                 # movs r0, r6
emit16(0xBD70)                 # pop {r4, r5, r6, pc}

while here() % 4:
    emit16(0x46C0)
label("tag")
code.extend(b"HGResourceProbe\0")
while here() % 4:
    code.append(0)
label("format")
code.extend(b"Resource size=%u\0")

for offset, target, arm_state in branches:
    instruction = CAVE + offset
    code[offset:offset + 4] = thumb_blx(instruction, target) if arm_state else thumb_bl(instruction, target)

for offset, register, target_name in adrs:
    instruction = CAVE + offset
    delta = labels[target_name] - ((instruction + 4) & ~3)
    if delta < 0 or delta % 4 or delta // 4 > 0xFF:
        raise ValueError(f"ADR out of range: {target_name} from {instruction:#x}")
    struct.pack_into("<H", code, offset, 0xA000 | (register << 8) | (delta // 4))

if len(code) > CAVE_CAPACITY:
    raise SystemExit(f"Probe exceeds selected cave: {len(code)} > {CAVE_CAPACITY}")

image[CAVE:CAVE + len(code)] = code
image[CALLSITE:CALLSITE + 4] = thumb_bl(CALLSITE, CAVE)
OUTPUT.write_bytes(image)
print(f"Patched combined native probe: {OUTPUT}")
print(f"Thumb trampoline range: {CAVE:#x}-{CAVE + len(code):#x}")

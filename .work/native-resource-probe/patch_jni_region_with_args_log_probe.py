#!/usr/bin/env python3
"""Log JNI bridge arguments, then call GetIntArrayRegion for diagnosis."""
from pathlib import Path
import struct

ROOT = Path(".work/native-resource-probe")
SOURCE = ROOT / "libgame-loadimage-probe.so"
OUTPUT = ROOT / "libgame-loadimage-jni-region-args-probe.so"
CAVE = 0xA826E
CAPACITY = 0x7E
CALLSITE = 0x5219C
LOG_PLT = 0x236FC
EXPECTED = bytes.fromhex("2b6f81461a6832605b687360")

image = bytearray(SOURCE.read_bytes())
if image[CALLSITE:CALLSITE + len(EXPECTED)] != EXPECTED:
    raise SystemExit("Unexpected JNI post-callback sequence; refusing patch")
if any(image[CAVE:CAVE + CAPACITY]):
    raise SystemExit("Selected code cave is not empty")

code = bytearray()
labels = {}
adr_fixups = []
blx_fixups = []


def emit16(word):
    code.extend(struct.pack("<H", word & 0xFFFF))


def here():
    return CAVE + len(code)


def label(name):
    labels[name] = here()


def adr(register, name):
    adr_fixups.append((len(code), register, name))
    emit16(0xA000 | (register << 8))


def thumb_blx(at, target):
    pc = (at + 4) & ~3
    delta = target - pc
    if delta & 3 or not -(1 << 25) <= delta < (1 << 25):
        raise ValueError("Thumb BLX out of range")
    encoded = delta & 0x01FFFFFF
    s = (encoded >> 24) & 1
    i1 = (encoded >> 23) & 1
    i2 = (encoded >> 22) & 1
    j1 = 1 ^ (i1 ^ s)
    j2 = 1 ^ (i2 ^ s)
    first = 0xF000 | (s << 10) | ((encoded >> 12) & 0x3FF)
    second = 0xC000 | (j1 << 13) | (j2 << 11) | ((encoded >> 1) & 0x7FE)
    return struct.pack("<HH", first, second)


emit16(0x4681)  # mov r9, r0 (preserve callback's FileDescriptor)
emit16(0xB082)  # sub sp, #8
emit16(0x9902)  # ldr r1, [sp, #8] (array argument from original JNI call)
emit16(0x9100)  # str r1, [sp, #0] (sixth logger argument)
emit16(0x9601)  # str r6, [sp, #4] (seventh logger argument)
emit16(0x2004)  # movs r0, #ANDROID_LOG_INFO
adr(1, "tag")
adr(2, "format")
emit16(0x4623)  # mov r3, r4 (JNIEnv)
blx_fixups.append(len(code))
code.extend(b"\0\0\0\0")
emit16(0xB002)  # add sp, #8
emit16(0x6823)  # ldr r3, [r4, #0] (JNIEnv function table)
emit16(0x22CB)  # movs r2, #203 (GetIntArrayRegion table slot)
emit16(0x0092)  # lsls r2, r2, #2
emit16(0x589B)  # ldr r3, [r3, r2]
emit16(0x469C)  # mov r12, r3
emit16(0x4620)  # mov r0, r4 (JNIEnv)
emit16(0x9900)  # ldr r1, [sp, #0] (int[] callback argument)
emit16(0x2200)  # movs r2, #0 (start)
emit16(0x2302)  # movs r3, #2 (length)
emit16(0xB082)  # sub sp, #8 (fifth argument area, aligned)
emit16(0x9600)  # str r6, [sp, #0] (native output pair)
emit16(0x47E0)  # blx r12
emit16(0xB002)  # add sp, #8
emit16(0x4648)  # mov r0, r9
emit16(0x4770)  # bx lr
while here() % 4:
    emit16(0x46C0)
label("tag")
code.extend(b"HGJNIRegion\0")
while here() % 4:
    code.append(0)
label("format")
code.extend(b"before region env=%p array=%p out=%p\0")

for offset, register, name in adr_fixups:
    instruction = CAVE + offset
    delta = labels[name] - ((instruction + 4) & ~3)
    if delta < 0 or delta % 4 or delta // 4 > 0xFF:
        raise ValueError("ADR target out of range")
    struct.pack_into("<H", code, offset, 0xA000 | (register << 8) | (delta // 4))
for offset in blx_fixups:
    instruction = CAVE + offset
    code[offset:offset + 4] = thumb_blx(instruction, LOG_PLT)
if len(code) > CAPACITY:
    raise SystemExit("Probe exceeds selected cave")

image[CAVE:CAVE + len(code)] = code
delta = CAVE - (CALLSITE + 4)
encoded = delta & 0x7FFFFF
call = struct.pack("<HH", 0xF000 | ((encoded >> 12) & 0x7FF), 0xF800 | ((encoded >> 1) & 0x7FF))
image[CALLSITE:CALLSITE + 4] = call
image[CALLSITE + 4:CALLSITE + 12] = struct.pack("<HHHH", 0x46C0, 0x46C0, 0x46C0, 0x46C0)
OUTPUT.write_bytes(image)
print(f"Built JNI region argument probe: {OUTPUT}; cave {CAVE:#x}-{CAVE + len(code):#x}")

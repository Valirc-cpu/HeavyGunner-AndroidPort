#!/usr/bin/env python3
"""Build a JNI region diagnostic variant from the restored load-image baseline."""
from pathlib import Path
import struct

ROOT = Path(".work/native-resource-probe")
SOURCE = ROOT / "libgame-loadimage-probe.so"
OUTPUT = ROOT / "libgame-loadimage-jniarray-region-probe.so"
CAVE = 0xA826E
CAVE_CAPACITY = 0x7E
CALLSITE = 0x5219C
GET_INT_ARRAY_REGION_INDEX = 203
EXPECTED_SEQUENCE = bytes.fromhex("2b6f81461a6832605b687360")

image = bytearray(SOURCE.read_bytes())
if image[CALLSITE:CALLSITE + len(EXPECTED_SEQUENCE)] != EXPECTED_SEQUENCE:
    raise SystemExit("Unexpected JNI array-copy sequence; refusing to patch")
if any(image[CAVE:CAVE + CAVE_CAPACITY]):
    raise SystemExit("Selected executable cave is not empty")

# Thumb trampoline: preserve the Java result, then copy the Java int[] into
# File::GetFullPathName's native output pair using JNIEnv.GetIntArrayRegion.
words = [
    0x4681,  # mov r9, r0 (preserve returned FileDescriptor jobject)
    0x6823,  # ldr r3, [r4, #0] (JNIEnv function table)
    0x22CB,  # movs r2, #203 (GetIntArrayRegion table slot)
    0x0092,  # lsls r2, r2, #2 (byte offset 812)
    0x589B,  # ldr r3, [r3, r2] (function pointer)
    0x469C,  # mov r12, r3
    0x4620,  # mov r0, r4 (JNIEnv)
    0x9900,  # ldr r1, [sp, #0] (same jintArray passed to Java callback)
    0x2200,  # movs r2, #0 (start index)
    0x2302,  # movs r3, #2 (two jint values)
    0xB082,  # sub sp, #8 (aligned fifth argument area)
    0x9600,  # str r6, [sp, #0] (native output pair)
    0x47E0,  # blx r12
    0xB002,  # add sp, #8
    0x4648,  # mov r0, r9 (restore returned FileDescriptor jobject)
    0x4770,  # bx lr
]
code = b"".join(struct.pack("<H", word) for word in words)
if len(code) > CAVE_CAPACITY:
    raise SystemExit("Trampoline exceeds selected cave")

image[CAVE:CAVE + len(code)] = code
image[CALLSITE:CALLSITE + 4] = b"\0\0\0\0"
branch_at = CALLSITE
branch_target = CAVE
delta = branch_target - (branch_at + 4)
if delta & 1 or not -(1 << 22) <= delta < (1 << 22):
    raise SystemExit("Thumb BL to trampoline is out of range")
encoded = delta & 0x7FFFFF
first = 0xF000 | ((encoded >> 12) & 0x7FF)
second = 0xF800 | ((encoded >> 1) & 0x7FF)
image[CALLSITE:CALLSITE + 4] = struct.pack("<HH", first, second)

# The trampoline writes both results directly; suppress the obsolete cached
# pointer copy that followed the callsite.
nops = struct.pack("<HHHH", 0x46C0, 0x46C0, 0x46C0, 0x46C0)
image[CALLSITE + 4:CALLSITE + 12] = nops
OUTPUT.write_bytes(image)
print(f"Patched JNI array-copy probe: {OUTPUT}")
print(f"Trampoline range: {CAVE:#x}-{CAVE + len(code):#x}")
print(f"Replaced cached jint* read at {CALLSITE:#x} with GetIntArrayRegion (slot {GET_INT_ARRAY_REGION_INDEX})")

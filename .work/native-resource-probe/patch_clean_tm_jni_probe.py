#!/usr/bin/env python3
"""Build a clean probe from the original library with only JNI and TM_Run fixes.

The JNI trampoline reacquires the callback's jint[] after Java returns, copies
its offset/length to native output, and releases the temporary view. The timer
change exits the current scan after freeing an inactive head node.
"""
from pathlib import Path
import hashlib
import struct

ROOT = Path(".work/native-resource-probe")
SOURCE = Path(".work/asset-diagnostic-project/lib/armeabi/libgame.so")
OUTPUT = ROOT / "libgame-clean-tm-jni-probe.so"
EXPECTED_SOURCE_SHA256 = "b14dd29ab8be902801802b1758f6f6d3caa82e02cd6760780db925bdfd360e37"
CALLSITE = 0x5219C
CALLSITE_BYTES = bytes.fromhex("2b6f81461a6832605b687360")
JNI_CAVE_EXPECTED_ZERO_MINIMUM = 128
TM_RUN_START = 0x6C09C
TM_RUN_END = 0x6C11A
TIMER_PATCH = 0x6C116
TIMER_EXPECTED = bytes.fromhex("231c")
TIMER_REPLACEMENT = bytes.fromhex("0023")

if not SOURCE.is_file():
    raise SystemExit(f"Original library is missing: {SOURCE}")
if OUTPUT.exists():
    raise SystemExit(f"Refusing to overwrite existing output: {OUTPUT}")

image = bytearray(SOURCE.read_bytes())
source_hash = hashlib.sha256(image).hexdigest()
if source_hash != EXPECTED_SOURCE_SHA256:
    raise SystemExit(f"Unexpected source library SHA-256: {source_hash}")
if image[:4] != b"\x7fELF" or struct.unpack_from("<H", image, 18)[0] != 40:
    raise SystemExit("Input is not an ARM ELF; refusing to patch")
if image[CALLSITE:CALLSITE + len(CALLSITE_BYTES)] != CALLSITE_BYTES:
    raise SystemExit("Unexpected JNI post-callback sequence; refusing to patch")
if image[TM_RUN_START:TM_RUN_END][TIMER_PATCH - TM_RUN_START:TIMER_PATCH - TM_RUN_START + 2] != TIMER_EXPECTED:
    raise SystemExit("Unexpected TM_Run head-removal sequence; refusing to patch")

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
if capacity < JNI_CAVE_EXPECTED_ZERO_MINIMUM or any(image[cave:cave + capacity]):
    raise SystemExit("RX-to-next-segment gap is not sufficiently large and zero-filled")

code = bytearray()
labels = {}
branch_fixups = []


def emit16(word):
    code.extend(struct.pack("<H", word & 0xFFFF))


def here():
    return cave + len(code)


def label(name):
    labels[name] = here()


def branch_eq(name):
    branch_fixups.append((len(code), name, True))
    emit16(0xD000)


def branch(name):
    branch_fixups.append((len(code), name, False))
    emit16(0xE000)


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


# Preserve the callback's jobject return in callee-saved r9 and keep the stack
# 8-byte aligned. The callback jint[] argument is at original [sp], now [sp,#16].
emit16(0xB500)  # push {lr}
emit16(0xB083)  # sub sp, #12
emit16(0x4681)  # mov r9, r0

# JNIEnv->GetIntArrayElements(env, callback_array, NULL).
emit16(0x6823)  # ldr r3, [r4]
emit16(0x22BB)  # movs r2, #187 (JNI table slot)
emit16(0x0092)  # lsls r2, r2, #2
emit16(0x589B)  # ldr r3, [r3, r2]
emit16(0x469C)  # mov ip, r3
emit16(0x4620)  # mov r0, r4 (JNIEnv)
emit16(0x9904)  # ldr r1, [sp, #16] (callback jint[])
emit16(0x2200)  # movs r2, #0 (isCopy)
emit16(0x47E0)  # blx ip
emit16(0x2800)  # cmp r0, #0
branch_eq("cached_fallback")

# Copy the refreshed offset/length into the output pair.
emit16(0x9000)  # str r0, [sp] (temporary jint* for release)
emit16(0x6803)  # ldr r3, [r0]
emit16(0x6033)  # str r3, [r6]
emit16(0x6843)  # ldr r3, [r0, #4]
emit16(0x6073)  # str r3, [r6, #4]

# Balance GetIntArrayElements without copying native changes back to Java.
emit16(0x6823)  # ldr r3, [r4]
emit16(0x22C3)  # movs r2, #195 (JNI table slot)
emit16(0x0092)  # lsls r2, r2, #2
emit16(0x589B)  # ldr r3, [r3, r2]
emit16(0x469C)  # mov ip, r3
emit16(0x4620)  # mov r0, r4 (JNIEnv)
emit16(0x9904)  # ldr r1, [sp, #16] (callback jint[])
emit16(0x9A00)  # ldr r2, [sp] (temporary jint*)
emit16(0x2302)  # movs r3, #JNI_ABORT
emit16(0x47E0)  # blx ip
branch("finish")

label("cached_fallback")
# Retain the original cached-buffer behavior if reacquiring the view fails.
emit16(0x6F2B)  # ldr r3, [r5, #0x70]
emit16(0x681A)  # ldr r2, [r3]
emit16(0x6032)  # str r2, [r6]
emit16(0x685B)  # ldr r3, [r3, #4]
emit16(0x6073)  # str r3, [r6, #4]

label("finish")
emit16(0xB003)  # add sp, #12
emit16(0x4648)  # mov r0, r9 (restore callback result)
emit16(0xBD00)  # pop {pc}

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
    raise SystemExit(f"JNI trampoline exceeds verified RX gap: {len(code)} > {capacity}")

image[cave:cave + len(code)] = code
new_segment_size = cave + len(code)
if new_segment_size >= next_load_offset:
    raise SystemExit("Extended executable segment would overlap the next PT_LOAD")
struct.pack_into("<I", image, phoff + rx_index * phentsize + 16, new_segment_size)
struct.pack_into("<I", image, phoff + rx_index * phentsize + 20, new_segment_size)
image[CALLSITE:CALLSITE + 4] = thumb_bl(CALLSITE, cave)
image[CALLSITE + 4:CALLSITE + 12] = struct.pack("<HHHH", 0x46C0, 0x46C0, 0x46C0, 0x46C0)
image[TIMER_PATCH:TIMER_PATCH + 2] = TIMER_REPLACEMENT

OUTPUT.write_bytes(image)
print(f"Built clean JNI/timer diagnostic library: {OUTPUT}")
print(f"Source SHA-256: {source_hash}")
print(f"JNI trampoline: {cave:#x}-{new_segment_size:#x} ({len(code)} bytes)")
print(f"JNI callsite: {CALLSITE:#x}; timer patch: {TIMER_PATCH:#x} {TIMER_EXPECTED.hex()} -> {TIMER_REPLACEMENT.hex()}")

#!/usr/bin/env python3
"""Refresh jint[] elements after the Java callback and release the temporary view."""
from pathlib import Path
import struct

ROOT = Path(".work/native-resource-probe")
SOURCE = ROOT / "libgame-loadimage-call-args-probe.so"
OUTPUT = ROOT / "libgame-jni-array-elements-after-callback-probe.so"
CALLSITE = 0x5219C
LOG_PLT = 0x236FC
EXPECTED = bytes.fromhex("2b6f81461a6832605b687360")
JNI_GET_INT_ARRAY_ELEMENTS = 187
JNI_RELEASE_INT_ARRAY_ELEMENTS = 195

image = bytearray(SOURCE.read_bytes())
if image[CALLSITE:CALLSITE + len(EXPECTED)] != EXPECTED:
    raise SystemExit("Unexpected JNI post-callback sequence; refusing to patch")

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
if rx_index is None:
    raise SystemExit("Could not identify the base RX PT_LOAD segment")
next_load_offset = min(header[1] for _, header in load_headers if header[1] > rx_header[1])
cave = rx_header[4]
capacity = next_load_offset - cave
if capacity < 128 or any(image[cave:cave + capacity]):
    raise SystemExit("RX-to-RW alignment gap is not large and zero-filled")

code = bytearray()
labels = {}
adr_fixups = []
blx_fixups = []
branch_fixups = []


def emit16(word):
    code.extend(struct.pack("<H", word & 0xFFFF))


def here():
    return cave + len(code)


def label(name):
    labels[name] = here()


def adr(register, name):
    adr_fixups.append((len(code), register, name))
    emit16(0xA000 | (register << 8))


def branch_ne(name):
    branch_fixups.append((len(code), name))
    emit16(0xD100)


def thumb_blx(at, target):
    pc = (at + 4) & ~3
    delta = target - pc
    if delta & 3 or not -(1 << 25) <= delta < (1 << 25):
        raise ValueError("Thumb BLX out of range")
    encoded = delta & 0x01FFFFFF
    sign = (encoded >> 24) & 1
    i1 = (encoded >> 23) & 1
    i2 = (encoded >> 22) & 1
    j1 = 1 ^ (i1 ^ sign)
    j2 = 1 ^ (i2 ^ sign)
    first = 0xF000 | (sign << 10) | ((encoded >> 12) & 0x3FF)
    second = 0xC000 | (j1 << 13) | (j2 << 11) | ((encoded >> 1) & 0x7FE)
    return struct.pack("<HH", first, second)


def thumb_bl(at, target):
    delta = target - (at + 4)
    if delta & 1 or not -(1 << 24) <= delta < (1 << 24):
        raise ValueError("Thumb BL out of range")
    encoded = delta & 0x01FFFFFF
    sign = (encoded >> 24) & 1
    i1 = (encoded >> 23) & 1
    i2 = (encoded >> 22) & 1
    j1 = 1 ^ (i1 ^ sign)
    j2 = 1 ^ (i2 ^ sign)
    first = 0xF000 | (sign << 10) | ((encoded >> 12) & 0x3FF)
    second = 0xD000 | (j1 << 13) | (j2 << 11) | ((encoded >> 1) & 0x7FF)
    return struct.pack("<HH", first, second)


emit16(0xB500)  # Save the call-site return address across nested calls.
emit16(0xB081)  # Keep the stack 8-byte aligned after saving LR.
emit16(0x4681)  # Preserve Java FileDescriptor result in callee-saved r9.
emit16(0xB082)  # Reserve aligned arguments for __android_log_print.
emit16(0x9904)  # Load callback int[] from the original stack argument area.
emit16(0x9100)  # Logger argument: array handle.
emit16(0x9601)  # Logger argument: native output pair.
emit16(0x2004)  # ANDROID_LOG_INFO.
adr(1, "tag")
adr(2, "format")
emit16(0x4623)  # Logger argument: JNIEnv.
blx_fixups.append(len(code))
code.extend(b"\0\0\0\0")
emit16(0xB002)  # Restore original stack pointer.

emit16(0x6823)  # Load JNIEnv function table.
emit16(0x22BB)  # GetIntArrayElements table slot 187.
emit16(0x0092)  # Convert slot to byte offset.
emit16(0x589B)  # Load function pointer.
emit16(0x469C)  # Move function pointer to ip/r12.
emit16(0x4620)  # r0 = JNIEnv.
emit16(0x9902)  # r1 = callback int[] global reference.
emit16(0x2200)  # r2 = isCopy = NULL.
emit16(0x47E0)  # Call GetIntArrayElements after Java returns.
emit16(0x2800)  # Test for a null elements pointer.
branch_ne("has_elements")

emit16(0x6F2B)  # Fall back to the cached view if acquisition failed.
emit16(0x681A)
emit16(0x6032)
emit16(0x685B)
emit16(0x6073)
emit16(0x4648)  # Restore Java FileDescriptor result.
emit16(0xB001)
emit16(0xBD00)

label("has_elements")
emit16(0xB084)  # Reserve aligned local storage without overwriting callback arguments.
emit16(0x9002)  # Save temporary elements pointer at local sp + 8.
emit16(0x6802)  # Load offset.
emit16(0x6032)  # Store offset to native output pair.
emit16(0x6843)  # Load length.
emit16(0x6073)  # Store length to native output pair.
emit16(0x9300)  # Keep length in the first stack vararg slot for logging.
emit16(0x4613)  # Logger argument: offset.
emit16(0x6F2A)  # Load the original cached jint* from context + 0x70.
emit16(0x9201)  # Pass cached jint* as the next stack vararg.
emit16(0x2004)  # ANDROID_LOG_INFO.
adr(1, "tag")
adr(2, "value_format")
blx_fixups.append(len(code))
code.extend(b"\0\0\0\0")
emit16(0x6823)  # Load JNIEnv function table.
emit16(0x22C3)  # ReleaseIntArrayElements table slot 195.
emit16(0x0092)
emit16(0x589B)
emit16(0x469C)
emit16(0x4620)  # r0 = JNIEnv.
emit16(0x9906)  # r1 = callback int[] global reference at original sp.
emit16(0x9A02)  # r2 = temporary elements pointer in local storage.
emit16(0x2302)  # r3 = JNI_ABORT; native did not modify the array.
emit16(0x47E0)  # Balance the temporary GetIntArrayElements call.
emit16(0xB004)  # Remove local storage without changing callback arguments.
emit16(0x4648)  # Restore Java FileDescriptor result.
emit16(0xB001)
emit16(0xBD00)  # Restore the original return address into PC.
while here() % 4:
    emit16(0x46C0)
label("tag")
code.extend(b"HGJNIGetElementsAfterCallback\0")
while here() % 4:
    code.append(0)
label("format")
code.extend(b"refresh elements env=%p array=%p out=%p\0")
while here() % 4:
    code.append(0)
label("value_format")
code.extend(b"refreshed offset=%d length=%d cached=%p fresh=%p\0")

for offset, register, name in adr_fixups:
    instruction = cave + offset
    delta = labels[name] - ((instruction + 4) & ~3)
    if delta < 0 or delta % 4 or delta // 4 > 0xFF:
        raise ValueError("ADR target out of range")
    struct.pack_into("<H", code, offset, 0xA000 | (register << 8) | (delta // 4))
for offset, name in branch_fixups:
    instruction = cave + offset
    delta = labels[name] - (instruction + 4)
    if delta & 1 or not -256 <= delta < 256:
        raise ValueError("Conditional branch out of range")
    struct.pack_into("<H", code, offset, 0xD100 | ((delta >> 1) & 0xFF))
for offset in blx_fixups:
    code[offset:offset + 4] = thumb_blx(cave + offset, LOG_PLT)
if len(code) > capacity:
    raise SystemExit("Trampoline exceeds RX-to-RW gap")

image[cave:cave + len(code)] = code
new_segment_size = cave + len(code)
if new_segment_size >= next_load_offset:
    raise SystemExit("Extended RX segment would overlap the next PT_LOAD")
struct.pack_into("<I", image, phoff + rx_index * phentsize + 16, new_segment_size)
struct.pack_into("<I", image, phoff + rx_index * phentsize + 20, new_segment_size)

branch = thumb_bl(CALLSITE, cave)
image[CALLSITE:CALLSITE + 4] = branch
image[CALLSITE + 4:CALLSITE + 12] = struct.pack("<HHHH", 0x46C0, 0x46C0, 0x46C0, 0x46C0)
OUTPUT.write_bytes(image)
print(f"Built post-callback JNI elements probe: {OUTPUT}")
print(f"RX PT_LOAD extended to {new_segment_size:#x}; trampoline {cave:#x}-{new_segment_size:#x}")

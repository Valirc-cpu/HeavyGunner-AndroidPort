#!/usr/bin/env python3
"""Log entry and return around handleCletEvent's checked callback call."""
import hashlib
import struct
from pathlib import Path

ROOT = Path(".work/native-resource-probe")
SOURCE = ROOT / "libgame-mainroom-gate-androidlog-probe.so"
OUTPUT = ROOT / "libgame-mainroom-callback-trace-probe.so"
EXPECTED_SOURCE_SHA256 = "d04ea608708f4a73c607913bd2a59561a431b2103ae35db7d3517fb8916370a9"
CALLSITE = 0x24C50
CALLSITE_EXPECTED = bytes.fromhex("281c311c")
EPILOGUE = 0x24C58
ANDROID_LOG_PRINT_PLT = 0x236FC

if not SOURCE.is_file():
    raise SystemExit(f"Expected gate-logger library is missing: {SOURCE}")
if OUTPUT.exists():
    raise SystemExit(f"Refusing to overwrite existing output: {OUTPUT}")

image = bytearray(SOURCE.read_bytes())
source_hash = hashlib.sha256(image).hexdigest()
if source_hash != EXPECTED_SOURCE_SHA256:
    raise SystemExit(f"Unexpected gate-logger library SHA-256: {source_hash}")
if image[:4] != b"\x7fELF" or struct.unpack_from("<H", image, 18)[0] != 40:
    raise SystemExit("Input is not an ARM ELF; refusing to patch")
if image[CALLSITE:CALLSITE + 4] != CALLSITE_EXPECTED:
    raise SystemExit("Callback argument-move callsite changed; refusing to patch")
if image[CALLSITE + 4:CALLSITE + 8] != bytes.fromhex("3a1c9847"):
    raise SystemExit("Original callback argument/call sequence changed; refusing to patch")

phoff = struct.unpack_from("<I", image, 28)[0]
phentsize = struct.unpack_from("<H", image, 42)[0]
phnum = struct.unpack_from("<H", image, 44)[0]
load_headers = []
rx_index = None
rx_header = None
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
cave = (rx_header[4] + 1) & ~1
capacity = next_load_offset - cave
if capacity < 128 or any(image[rx_header[1] + rx_header[4]:cave]):
    raise SystemExit("RX extension boundary is not halfword-aligned and zero-filled")
if any(image[cave:cave + capacity]):
    raise SystemExit("RX-to-next-segment cave is not zero-filled")

code = bytearray()
labels = {}
adr_fixups = []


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


# The callsite is reached only after its existing non-null callback check.
# Save callback/LR; 8-byte local areas keep each call AAPCS-aligned.
emit16(0xB508)  # push {r3, lr}
emit16(0xB084)  # sub sp, #16
emit16(0x9500)  # str r5, [sp] (callback arg 0 / event type)
emit16(0x9601)  # str r6, [sp, #4] (callback arg 1)
emit16(0x9702)  # str r7, [sp, #8] (callback arg 2)
emit16(0x9B04)  # ldr r3, [sp, #16] (saved callback pointer)
emit16(0x2004)  # ANDROID_LOG_INFO
adr(1, "tag")
adr(2, "entry_format")
code.extend(thumb_blx(here(), ANDROID_LOG_PRINT_PLT))
emit16(0xB004)  # add sp, #16

# Recreate the exact original r0-r2 arguments and interworking indirect call.
emit16(0x1C28)  # adds r0, r5, #0
emit16(0x1C31)  # adds r1, r6, #0
emit16(0x1C3A)  # adds r2, r7, #0
emit16(0x9B00)  # ldr r3, [sp] (saved callback pointer)
emit16(0x4798)  # blx r3

# Preserve callback r0 across the return logger, then continue at original restore.
emit16(0xB082)  # sub sp, #8
emit16(0x9000)  # str r0, [sp] (callback return value)
emit16(0x9B02)  # ldr r3, [sp, #8] (saved callback pointer)
emit16(0x2004)  # ANDROID_LOG_INFO
adr(1, "tag")
adr(2, "return_format")
code.extend(thumb_blx(here(), ANDROID_LOG_PRINT_PLT))
emit16(0x9800)  # ldr r0, [sp] (restore callback return value)
emit16(0xB002)  # add sp, #8 (return-log locals)
emit16(0xB002)  # add sp, #8 (saved callback and LR)
code.extend(thumb_bl(here(), EPILOGUE))

while here() % 4:
    emit16(0x46C0)  # nop
label("tag")
code.extend(b"HGCallbackTrace\0")
while here() % 4:
    code.append(0)
label("entry_format")
code.extend(b"enter cb=%p event=%08x arg2=%d arg3=%d\0")
while here() % 4:
    code.append(0)
label("return_format")
code.extend(b"return cb=%p result=%d\0")

for offset, register, name in adr_fixups:
    instruction = cave + offset
    delta = labels[name] - ((instruction + 4) & ~3)
    if delta < 0 or delta % 4 or delta // 4 > 0xFF:
        raise ValueError(f"ADR target out of range: {name}")
    struct.pack_into("<H", code, offset, 0xA000 | (register << 8) | (delta // 4))

if len(code) > capacity:
    raise SystemExit(f"Callback trampoline exceeds RX gap: {len(code)} > {capacity}")
new_segment_size = cave + len(code)
if new_segment_size >= next_load_offset:
    raise SystemExit("Extended executable segment would overlap the next PT_LOAD")

image[cave:cave + len(code)] = code
struct.pack_into("<I", image, phoff + rx_index * phentsize + 16, new_segment_size)
struct.pack_into("<I", image, phoff + rx_index * phentsize + 20, new_segment_size)
image[CALLSITE:CALLSITE + 4] = thumb_bl(CALLSITE, cave)

OUTPUT.write_bytes(image)
print(f"Built isolated callback entry/return probe library: {OUTPUT}")
print(f"Source SHA-256: {source_hash}")
print(f"Output SHA-256: {hashlib.sha256(image).hexdigest()}")
print(f"Callback trampoline: {cave:#x}-{new_segment_size:#x} ({len(code)} bytes)")
print(f"Replaced only argument setup at {CALLSITE:#x}; original null and epilogue paths are untouched")

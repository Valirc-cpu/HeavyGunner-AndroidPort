#!/usr/bin/env python3
"""Add state snapshots around handleCletEvent's checked callback invocation."""
import hashlib
import struct
from pathlib import Path

ROOT = Path(".work/native-resource-probe")
SOURCE = ROOT / "libgame-mainroom-gate-androidlog-probe.so"
OUTPUT = ROOT / "libgame-mainroom-state-fields-3c-probe.so"
EXPECTED_SOURCE_SHA256 = "d04ea608708f4a73c607913bd2a59561a431b2103ae35db7d3517fb8916370a9"
CALLSITE = 0x24C50
CALLSITE_EXPECTED = bytes.fromhex("281c311c")
CALLBACK_SEQUENCE = bytes.fromhex("3a1c9847")
EPILOGUE = 0x24C58
APP_MAINROOM_GOT_OFFSET = 0x3EC
ANDROID_LOG_PRINT_PLT = 0x236FC

if not SOURCE.is_file():
    raise SystemExit(f"Expected validated gate-logger library is missing: {SOURCE}")
if OUTPUT.exists():
    raise SystemExit(f"Refusing to overwrite existing output: {OUTPUT}")

image = bytearray(SOURCE.read_bytes())
source_hash = hashlib.sha256(image).hexdigest()
if source_hash != EXPECTED_SOURCE_SHA256:
    raise SystemExit(f"Unexpected gate-logger library SHA-256: {source_hash}")
if image[:4] != b"\x7fELF" or struct.unpack_from("<H", image, 18)[0] != 40:
    raise SystemExit("Input is not an ARM ELF; refusing to patch")
if image[CALLSITE:CALLSITE + 4] != CALLSITE_EXPECTED:
    raise SystemExit("Callback argument setup changed; refusing to patch")
if image[CALLSITE + 4:CALLSITE + 8] != CALLBACK_SEQUENCE:
    raise SystemExit("Original callback call sequence changed; refusing to patch")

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


def load_app_mainroom(pointer_register, offset_register):
    emit16(0x2000 | (pointer_register << 8) | (APP_MAINROOM_GOT_OFFSET >> 4))
    emit16(0x0000 | (4 << 6) | (pointer_register << 3) | pointer_register)
    emit16(0x3000 | (pointer_register << 8) | (APP_MAINROOM_GOT_OFFSET & 0xF))
    emit16(0x5800 | (pointer_register << 6) | (4 << 3) | pointer_register)


# The existing non-null gate and caller argument registers remain untouched.
# r4 is handleCletEvent's GOT base; slot +0x3ec is appMainroom.
# All logger calls retain 8-byte AAPCS stack alignment.
emit16(0xB508)  # push {r3, lr}; r3 is the checked callback pointer
emit16(0xB088)  # sub sp, #32
emit16(0x9501)  # str r5, [sp, #4] (callback arg 0 / event type)
emit16(0x9602)  # str r6, [sp, #8] (callback arg 1)
emit16(0x9703)  # str r7, [sp, #12] (callback arg 2)
load_app_mainroom(0, 1)
emit16(0x9000)  # str r0, [sp] (appMainroom)
emit16(0x2171)  # movs r1, #0x71
emit16(0x5C41)  # ldrb r1, [r0, r1]
emit16(0x9104)  # str r1, [sp, #16]
emit16(0x6841)  # ldr r1, [r0, #4]
emit16(0x9105)  # str r1, [sp, #20]
emit16(0x213D)  # movs r1, #0x3d
emit16(0x5C41)  # ldrb r1, [r0, r1]
emit16(0x9106)  # str r1, [sp, #24]
emit16(0x213C)  # movs r1, #0x3c
emit16(0x5C41)  # ldrb r1, [r0, r1]
emit16(0x9107)  # str r1, [sp, #28]
emit16(0x9B08)  # ldr r3, [sp, #32] (saved callback pointer)
emit16(0x2004)  # ANDROID_LOG_INFO
adr(1, "tag")
adr(2, "entry_format")
code.extend(thumb_blx(here(), ANDROID_LOG_PRINT_PLT))
emit16(0xB008)  # add sp, #32

# Recreate the original arguments and invoke the exact checked function pointer.
emit16(0x1C28)  # adds r0, r5, #0
emit16(0x1C31)  # adds r1, r6, #0
emit16(0x1C3A)  # adds r2, r7, #0
emit16(0x9B00)  # ldr r3, [sp] (saved callback pointer)
emit16(0x4798)  # blx r3

# Snapshot after return; preserve the callback's r0 and original r5-r7 arguments.
emit16(0xB08A)  # sub sp, #40; keep 8-byte alignment and saved pointer separate
emit16(0x9000)  # str r0, [sp] (callback result)
load_app_mainroom(1, 2)
emit16(0x9101)  # str r1, [sp, #4] (appMainroom)
emit16(0x9502)  # str r5, [sp, #8] (callback arg 0 / event type)
emit16(0x9603)  # str r6, [sp, #12] (callback arg 1)
emit16(0x9704)  # str r7, [sp, #16] (callback arg 2)
emit16(0x2271)  # movs r2, #0x71
emit16(0x5C8A)  # ldrb r2, [r1, r2]
emit16(0x9205)  # str r2, [sp, #20]
emit16(0x684A)  # ldr r2, [r1, #4]
emit16(0x9206)  # str r2, [sp, #24]
emit16(0x223D)  # movs r2, #0x3d
emit16(0x5C8A)  # ldrb r2, [r1, r2]
emit16(0x9207)  # str r2, [sp, #28]
emit16(0x223C)  # movs r2, #0x3c
emit16(0x5C8A)  # ldrb r2, [r1, r2]
emit16(0x9208)  # str r2, [sp, #32]
emit16(0x9B0A)  # ldr r3, [sp, #40] (saved callback pointer)
emit16(0x2004)  # ANDROID_LOG_INFO
adr(1, "tag")
adr(2, "return_format")
code.extend(thumb_blx(here(), ANDROID_LOG_PRINT_PLT))
emit16(0x9800)  # ldr r0, [sp] (restore callback result)
emit16(0xB00A)  # add sp, #40
emit16(0xB002)  # add sp, #8 (restore callback pointer/LR save)
code.extend(thumb_bl(here(), EPILOGUE))

while here() % 4:
    emit16(0x46C0)
label("tag")
code.extend(b"HGMainroomState3c\0")
while here() % 4:
    code.append(0)
label("entry_format")
code.extend(b"enter cb=%p main=%p args=%08x,%08x,%08x fields71=%u field4=%08x field3d=%u field3c=%u\0")
while here() % 4:
    code.append(0)
label("return_format")
code.extend(b"return cb=%p result=%d main=%p args=%08x,%08x,%08x fields71=%u field4=%08x field3d=%u field3c=%u\0")

for offset, register, name in adr_fixups:
    instruction = cave + offset
    delta = labels[name] - ((instruction + 4) & ~3)
    if delta < 0 or delta % 4 or delta // 4 > 0xFF:
        raise ValueError(f"ADR target out of range: {name}")
    struct.pack_into("<H", code, offset, 0xA000 | (register << 8) | (delta // 4))

if len(code) > capacity:
    raise SystemExit(f"State-field callback trampoline exceeds RX gap: {len(code)} > {capacity}")
new_segment_size = cave + len(code)
if new_segment_size >= next_load_offset:
    raise SystemExit("Extended executable segment would overlap the next PT_LOAD")

image[cave:cave + len(code)] = code
struct.pack_into("<I", image, phoff + rx_index * phentsize + 16, new_segment_size)
struct.pack_into("<I", image, phoff + rx_index * phentsize + 20, new_segment_size)
image[CALLSITE:CALLSITE + 4] = thumb_bl(CALLSITE, cave)

OUTPUT.write_bytes(image)
print(f"Built diagnostic callback field+0x3c logger: {OUTPUT}")
print(f"Source SHA-256: {source_hash}")
print(f"Output SHA-256: {hashlib.sha256(image).hexdigest()}")
print(f"Trampoline: {cave:#x}-{new_segment_size:#x} ({len(code)} bytes)")
print(f"Hooked only the existing checked callback call at {CALLSITE:#x}")

#!/usr/bin/env python3
"""Log CreateImageEx arguments before calling the native image backend."""
from pathlib import Path
import struct

SOURCE = Path(".work/asset-diagnostic-project/lib/armeabi/libgame.so")
OUTPUT = Path(".work/native-resource-probe/libgame-loadimage-call-args-probe.so")
CAVE = 0xA7FB8
CAVE_SCAN = 0x180
CALLSITE = 0x23F68
CREATE_IMAGE_EX = 0x696B8
ANDROID_LOG_PRINT_GOT = 0xB6418
EXPECTED_CALL = bytes.fromhex("45f0a6fb")

image = bytearray(SOURCE.read_bytes())
if image[CALLSITE:CALLSITE + 4] != EXPECTED_CALL:
    raise SystemExit("Unexpected LoadImage call bytes; refusing to patch")
if any(image[CAVE:CAVE + 0x100]):
    raise SystemExit("Selected executable cave is not empty")

code = bytearray()
labels = {}
adr_fixups = []
ldr_fixups = []
bl_fixups = []
log_got_add_offsets = []
args_log_got_add_offsets = []
cave_capacity = next((index for index, value in enumerate(image[CAVE:CAVE + CAVE_SCAN]) if value), CAVE_SCAN)
if cave_capacity < 0x100:
    raise SystemExit(f"Executable padding is too short: {cave_capacity:#x}")


def u16(value):
    return struct.pack("<H", value & 0xFFFF)


def here():
    return CAVE + len(code)


def emit16(value):
    code.extend(u16(value))


def label(name):
    labels[name] = here()


def adr(register, target_name):
    adr_fixups.append((len(code), register, target_name))
    emit16(0xA000 | (register << 8))


def ldr_literal(register, target_name):
    ldr_fixups.append((len(code), register, target_name))
    emit16(0x4800 | (register << 8))


def bl(target):
    bl_fixups.append((len(code), target))
    code.extend(b"\0\0\0\0")


def thumb_bl(at, target):
    displacement = target - (at + 4)
    if displacement & 1 or not -(1 << 22) <= displacement < (1 << 22):
        raise ValueError(f"Thumb BL out of range/alignment: {at:#x} -> {target:#x}")
    encoded = displacement & 0x7FFFFF
    first = 0xF000 | ((encoded >> 12) & 0x7FF)
    second = 0xF800 | ((encoded >> 1) & 0x7FF)
    return u16(first) + u16(second)


# Preserve the output handle, log every input, and then forward the original call.
emit16(0xB530)  # push {r4, r5, lr}
emit16(0xB083)  # sub sp, #12; maintain 8-byte stack alignment
emit16(0x4605)  # Preserve output pointer in callee-saved r5.
emit16(0x9806)  # Load the original fifth argument.
emit16(0x9000)  # Forward the fifth argument at [sp].
emit16(0x9101)  # Save data pointer at [sp, #4].
emit16(0x9302)  # Save data size at [sp, #8].

# Log the outgoing backend arguments before a failing call can crash.
emit16(0x2004)  # ANDROID_LOG_INFO.
adr(1, "args_tag")
adr(2, "args_format")
emit16(0x462B)  # Logger argument: output pointer.
ldr_literal(4, "args_log_got_delta")
emit16(0x447C)  # add r4, pc
args_log_got_add_offsets.append(len(code) - 2)
emit16(0x6824)  # ldr r4, [r4]
emit16(0x47A0)  # blx r4

# Restore arguments and call the real backend.
emit16(0x4628)  # r0 = output pointer.
emit16(0x9901)  # r1 = data pointer.
emit16(0x2200)  # r2 = 0, unchanged from LoadImage.
emit16(0x9B02)  # r3 = data size.
bl(CREATE_IMAGE_EX)
emit16(0x4604)  # Preserve backend return value in r4.
emit16(0x9500)  # Put output pointer in the variadic argument area.

# Log the backend result and input without changing the return value.
emit16(0x2004)  # ANDROID_LOG_INFO.
adr(1, "tag")
adr(2, "format")
emit16(0x4623)  # mov r3, r4
ldr_literal(5, "log_got_delta")
emit16(0x447D)  # add r5, pc
log_got_add_offsets.append(len(code) - 2)
emit16(0x682D)  # ldr r5, [r5]
emit16(0x47A8)  # blx r5
emit16(0x1C20)  # movs r0, r4
emit16(0xB003)  # add sp, #12
emit16(0xBD30)  # pop {r4, r5, pc}

while here() % 4:
    emit16(0x46C0)  # nop
label("args_tag")
code.extend(b"HGImageCallProbe\0")
while here() % 4:
    code.append(0)
label("args_format")
code.extend(b"CreateImageEx args out=%p flags=%u data=%p size=%u\0")
while here() % 4:
    code.append(0)
label("tag")
code.extend(b"HGImageHandleProbe\0")
while here() % 4:
    code.append(0)
label("format")
code.extend(b"CreateImageEx ret=%08x out=%08x data=%08x size=%u\0")
while here() % 4:
    code.append(0)
label("args_log_got_delta")
code.extend(b"\x00\x00\x00\x00")
label("log_got_delta")
code.extend(b"\x00\x00\x00\x00")

for add_offset in args_log_got_add_offsets:
    add_address = CAVE + add_offset
    pc = (add_address + 4) & ~3
    displacement = ANDROID_LOG_PRINT_GOT - pc
    struct.pack_into("<I", code, labels["args_log_got_delta"] - CAVE, displacement & 0xFFFFFFFF)
for add_offset in log_got_add_offsets:
    add_address = CAVE + add_offset
    pc = (add_address + 4) & ~3
    displacement = ANDROID_LOG_PRINT_GOT - pc
    struct.pack_into("<I", code, labels["log_got_delta"] - CAVE, displacement & 0xFFFFFFFF)

for offset, register, target_name in adr_fixups:
    instruction = CAVE + offset
    pc = (instruction + 4) & ~3
    displacement = labels[target_name] - pc
    if displacement < 0 or displacement % 4 or displacement // 4 > 0xFF:
        raise ValueError(f"ADR out of range: {target_name} from {instruction:#x}")
    struct.pack_into("<H", code, offset, 0xA000 | (register << 8) | (displacement // 4))

for offset, register, target_name in ldr_fixups:
    instruction = CAVE + offset
    pc = (instruction + 4) & ~3
    displacement = labels[target_name] - pc
    if displacement < 0 or displacement % 4 or displacement // 4 > 0xFF:
        raise ValueError(f"LDR literal out of range: {target_name} from {instruction:#x}")
    struct.pack_into("<H", code, offset, 0x4800 | (register << 8) | (displacement // 4))

for offset, target in bl_fixups:
    code[offset:offset + 4] = thumb_bl(CAVE + offset, target)

if len(code) > cave_capacity:
    raise SystemExit(f"Probe exceeds verified RX padding: {len(code)} > {cave_capacity}")

image[CAVE:CAVE + len(code)] = code
image[CALLSITE:CALLSITE + 4] = thumb_bl(CALLSITE, CAVE)
OUTPUT.write_bytes(image)
print(f"Patched native probe: {OUTPUT}")
print(f"Cave range: {CAVE:#x}-{CAVE + len(code):#x}")
print(f"Replaced call at {CALLSITE:#x}: {EXPECTED_CALL.hex()} -> {image[CALLSITE:CALLSITE + 4].hex()}")

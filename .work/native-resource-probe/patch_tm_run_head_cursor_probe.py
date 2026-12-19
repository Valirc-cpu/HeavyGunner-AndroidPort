#!/usr/bin/env python3
"""Diagnostic variant: stop TM_Run after freeing an inactive head node.

The original path advances its scan cursor to the node it just freed. Returning
from this scan after updating the list head avoids dereferencing that freed node;
remaining timers are visited on the next nativeRender frame.
"""
import struct
from pathlib import Path

ROOT = Path(".work/native-resource-probe")
SOURCE = ROOT / "libgame-jni-array-elements-after-callback-probe.so"
BASELINE = Path(".work/asset-diagnostic-project/lib/armeabi/libgame.so")
OUTPUT = ROOT / "libgame-tm-run-head-cursor-probe.so"
TM_RUN_START = 0x6C09C
TM_RUN_END = 0x6C11A
PATCH_ADDRESS = 0x6C116
EXPECTED = bytes.fromhex("231c")  # adds r3, r4, 0: cursor = just-freed node
REPLACEMENT = bytes.fromhex("0023")  # movs r3, 0: finish this scan after head removal

if not SOURCE.is_file() or not BASELINE.is_file():
    raise SystemExit("Required diagnostic or verified baseline library is missing")
if OUTPUT.exists():
    raise SystemExit(f"Refusing to overwrite existing output: {OUTPUT}")

image = bytearray(SOURCE.read_bytes())
baseline = BASELINE.read_bytes()
if image[:4] != b"\x7fELF" or struct.unpack_from("<H", image, 18)[0] != 40:
    raise SystemExit("Input is not an ARM ELF; refusing to patch")
if image[TM_RUN_START:TM_RUN_END] != baseline[TM_RUN_START:TM_RUN_END]:
    raise SystemExit("TM_Run differs from the source APK baseline; refusing to patch")
if image[PATCH_ADDRESS:PATCH_ADDRESS + len(EXPECTED)] != EXPECTED:
    raise SystemExit("Unexpected TM_Run head-removal sequence; refusing to patch")

image[PATCH_ADDRESS:PATCH_ADDRESS + len(REPLACEMENT)] = REPLACEMENT
if image[TM_RUN_START:TM_RUN_END] == baseline[TM_RUN_START:TM_RUN_END]:
    raise SystemExit("Patch did not alter the expected TM_Run range")

OUTPUT.write_bytes(image)
print(f"Built isolated TM_Run head-cursor diagnostic library: {OUTPUT}")
print(f"Changed only {PATCH_ADDRESS:#x}: {EXPECTED.hex()} -> {REPLACEMENT.hex()}")

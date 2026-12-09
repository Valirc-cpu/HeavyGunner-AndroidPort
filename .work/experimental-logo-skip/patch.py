from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED

source = Path("HeavyGunner3D-InfinixNote30-Android14-legacy.apk")
output = Path(".work/experimental-logo-skip/HeavyGunner3D-logo-skip-experimental-unsigned.apk")
member = "lib/armeabi/libgame.so"
patch_offset = 0x244D4
original_call = bytes.fromhex("09 f0 da f9")
nops = bytes.fromhex("00 bf 00 bf")

with ZipFile(source) as apk:
    library = bytearray(apk.read(member))
    if library[patch_offset:patch_offset + 4] != original_call:
        raise SystemExit("Unexpected native bytes at DrawLogo call; refusing to patch")
    library[patch_offset:patch_offset + 4] = nops

    with ZipFile(output, "w", ZIP_DEFLATED) as rebuilt:
        for entry in apk.infolist():
            if entry.filename.upper().startswith("META-INF/"):
                continue
            data = library if entry.filename == member else apk.read(entry.filename)
            rebuilt.writestr(entry, data)

print(f"Wrote experimental APK: {output}")

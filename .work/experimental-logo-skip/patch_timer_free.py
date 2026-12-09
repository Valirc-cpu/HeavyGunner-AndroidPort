from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED

source = Path("HeavyGunner3D-InfinixNote30-Android14-legacy.apk")
output = Path(".work/experimental-logo-skip/HeavyGunner3D-timer-free-skip-unsigned.apk")
member = "lib/armeabi/libgame.so"
patches = (
    (0x244D4, bytes.fromhex("09 f0 da f9"), bytes.fromhex("00 bf 00 bf")),
    (0x6C112, bytes.fromhex("b7 f7 ec ec"), bytes.fromhex("00 bf 00 bf")),
)

with ZipFile(source) as apk:
    library = bytearray(apk.read(member))
    for offset, expected, replacement in patches:
        if library[offset:offset + len(expected)] != expected:
            raise SystemExit(f"Unexpected native bytes at 0x{offset:x}; refusing to patch")
        library[offset:offset + len(expected)] = replacement

    with ZipFile(output, "w", ZIP_DEFLATED) as rebuilt:
        for entry in apk.infolist():
            if entry.filename.upper().startswith("META-INF/"):
                continue
            data = library if entry.filename == member else apk.read(entry.filename)
            rebuilt.writestr(entry, data)

print(f"Wrote diagnostic APK: {output}")

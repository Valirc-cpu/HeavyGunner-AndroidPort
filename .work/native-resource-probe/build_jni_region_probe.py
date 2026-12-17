#!/usr/bin/env python3
"""Build a signed JNI-region diagnostic APK without modifying the baseline project."""
from pathlib import Path
from shutil import copytree
from tempfile import TemporaryDirectory
import subprocess

ROOT = Path(".work/native-resource-probe")
PROJECT = ROOT / "project"
BASELINE_LIBRARY = ROOT / "libgame-loadimage-probe.so"
PATCHED_LIBRARY = ROOT / "libgame-loadimage-jniarray-region-probe.so"
UNSIGNED_APK = ROOT / "HeavyGunner3D-native-jniarray-region-unsigned.apk"
SIGNED_APK = ROOT / "HeavyGunner3D-native-jniarray-region-probe.apk"
KEYSTORE = ROOT / "native-probe.keystore"
PASSWORD_FILE = ROOT / ".signing-pass"

project_library = PROJECT / "lib/armeabi/libgame.so"
if project_library.read_bytes() != BASELINE_LIBRARY.read_bytes():
    raise SystemExit("Baseline project library changed; refusing to build")

with TemporaryDirectory(prefix="heavygunner-jni-region-") as temporary:
    temporary_project = Path(temporary) / "project"
    copytree(PROJECT, temporary_project)
    (temporary_project / "lib/armeabi/libgame.so").write_bytes(PATCHED_LIBRARY.read_bytes())
    subprocess.run(
        [
            "java",
            "-jar",
            ".tools/apktool_3.0.3.jar",
            "b",
            str(temporary_project),
            "-o",
            str(UNSIGNED_APK),
        ],
        check=True,
    )

password = PASSWORD_FILE.read_text().strip()
subprocess.run(
    [
        "jarsigner",
        "-sigalg",
        "SHA256withRSA",
        "-digestalg",
        "SHA-256",
        "-keystore",
        str(KEYSTORE),
        "-storepass",
        password,
        "-keypass",
        password,
        "-signedjar",
        str(SIGNED_APK),
        str(UNSIGNED_APK),
        "native-probe",
    ],
    check=True,
    stdout=subprocess.DEVNULL,
)
SIGNED_APK.chmod(0o600)
print(f"Built diagnostic APK: {SIGNED_APK}")

#!/usr/bin/env python3
"""Build the post-callback GetIntArrayElements diagnostic APK."""
from pathlib import Path
from shutil import copytree
from tempfile import TemporaryDirectory
import subprocess

ROOT = Path(".work/native-resource-probe")
PROJECT = ROOT / "project"
BASELINE_LIBRARY = ROOT / "libgame-loadimage-probe.so"
PATCHED_LIBRARY = ROOT / "libgame-jni-array-elements-after-callback-probe.so"
UNSIGNED_APK = ROOT / "HeavyGunner3D-native-jni-array-elements-after-callback-unsigned.apk"
SIGNED_APK = ROOT / "HeavyGunner3D-native-jni-array-elements-after-callback-probe.apk"
KEYSTORE = ROOT / "native-probe.keystore"
PASSWORD_FILE = ROOT / ".signing-pass"

project_library = PROJECT / "lib/armeabi/libgame.so"
if project_library.read_bytes() != BASELINE_LIBRARY.read_bytes():
    raise SystemExit("Baseline project library changed; refusing to build")
if not PATCHED_LIBRARY.is_file():
    raise SystemExit(f"Patched library is missing: {PATCHED_LIBRARY}")
if not KEYSTORE.is_file() or not PASSWORD_FILE.is_file():
    raise SystemExit("Local probe signing material is missing")

with TemporaryDirectory(prefix="heavygunner-jni-elements-after-callback-") as temporary:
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

subprocess.run(
    [
        "jarsigner",
        "-sigalg",
        "SHA256withRSA",
        "-digestalg",
        "SHA-256",
        "-keystore",
        str(KEYSTORE),
        "-storepass:file",
        str(PASSWORD_FILE),
        "-keypass:file",
        str(PASSWORD_FILE),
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

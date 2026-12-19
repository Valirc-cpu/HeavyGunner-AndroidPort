#!/usr/bin/env python3
"""Build and sign an isolated timer-head diagnostic APK."""
import subprocess
from pathlib import Path
from shutil import copytree
from tempfile import TemporaryDirectory

ROOT = Path(".work/native-resource-probe")
PROJECT = ROOT / "project"
PROJECT_LIBRARY = PROJECT / "lib/armeabi/libgame.so"
BASELINE_LIBRARY = ROOT / "libgame-loadimage-probe.so"
PATCHED_LIBRARY = ROOT / "libgame-tm-run-head-cursor-probe.so"
UNSIGNED_APK = ROOT / "HeavyGunner3D-native-tm-head-cursor-unsigned.apk"
SIGNED_APK = ROOT / "HeavyGunner3D-native-tm-head-cursor-probe.apk"
KEYSTORE = ROOT / "native-probe.keystore"
PASSWORD_FILE = ROOT / ".signing-pass"

if PROJECT_LIBRARY.read_bytes() != BASELINE_LIBRARY.read_bytes():
    raise SystemExit("Probe project baseline changed; refusing to build")
if not PATCHED_LIBRARY.is_file():
    raise SystemExit(f"Patched library is missing: {PATCHED_LIBRARY}")
if not KEYSTORE.is_file() or not PASSWORD_FILE.is_file():
    raise SystemExit("Local probe signing material is missing")
if UNSIGNED_APK.exists() or SIGNED_APK.exists():
    raise SystemExit("Refusing to overwrite an existing timer-probe APK")

with TemporaryDirectory(prefix="heavygunner-timer-head-cursor-") as temporary:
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
print(f"Built isolated timer diagnostic APK: {SIGNED_APK}")

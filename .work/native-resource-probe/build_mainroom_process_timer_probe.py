#!/usr/bin/env python3
"""Package the bounded MainRoom Process/timer diagnostic for probe user 0."""
import hashlib
import struct
import subprocess
from pathlib import Path
from shutil import copytree
from tempfile import TemporaryDirectory

ROOT = Path(".work/native-resource-probe")
BASE_PROJECT = Path(".work/android13-compat")
BASE_LIBRARY = BASE_PROJECT / "lib/armeabi/libgame.so"
BASE_LOGO = BASE_PROJECT / "assets/common/game_res/Logo.png.jpg"
PATCHED_LIBRARY = ROOT / "libgame-mainroom-process-timer-probe.so"
UNSIGNED_APK = ROOT / "HeavyGunner3D-native-mainroom-process-timer-unsigned.apk"
SIGNED_APK = ROOT / "HeavyGunner3D-native-mainroom-process-timer-probe.apk"
KEYSTORE = ROOT / "native-probe.keystore"
PASSWORD_FILE = ROOT / ".signing-pass"
EXPECTED_BASE_LIBRARY_SHA256 = "b14dd29ab8be902801802b1758f6f6d3caa82e02cd6760780db925bdfd360e37"
EXPECTED_PATCHED_LIBRARY_SHA256 = "1df3cdd0d5c21d8a2fc339c83f50c3fc457440f90479c14ec48a5c7aaf60c361"
EXPECTED_BASELINE_APK_SHA256 = "5e2d80d8e580f83062411fbbdbba5d95e88c82bd6572fece7663734dd0ef17f4"


def sha256(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


for required in (BASE_PROJECT, BASE_LIBRARY, BASE_LOGO, PATCHED_LIBRARY, KEYSTORE, PASSWORD_FILE):
    if not required.exists():
        raise SystemExit(f"Required probe input is missing: {required}")
for output in (UNSIGNED_APK, SIGNED_APK):
    if output.exists():
        raise SystemExit(f"Refusing to overwrite existing output: {output}")

base_hash = sha256(BASE_LIBRARY)
patched_hash = sha256(PATCHED_LIBRARY)
if base_hash != EXPECTED_BASE_LIBRARY_SHA256:
    raise SystemExit(f"Unexpected pristine source library SHA-256: {base_hash}")
if patched_hash != EXPECTED_PATCHED_LIBRARY_SHA256:
    raise SystemExit(f"Unexpected diagnostic library SHA-256: {patched_hash}")
image = PATCHED_LIBRARY.read_bytes()
if image[:4] != b"\x7fELF" or struct.unpack_from("<HH", image, 16) != (3, 40):
    raise SystemExit("Diagnostic library is not an ELF32 ARM shared library")

source_manifest = (BASE_PROJECT / "AndroidManifest.xml").read_text()
if 'package="com.com2us.HG"' not in source_manifest or 'android:targetSdkVersion="22"' not in source_manifest:
    raise SystemExit("Unexpected source package or target SDK")
manifest_replacements = (
    ('package="com.com2us.HG"', 'package="com.heavygunner.nativeprobe"', 1),
    ('android:name=".MainActivityGoogle"', 'android:name="com.com2us.HG.MainActivityGoogle"', 1),
    ('android:name="com.com2us.HG"', 'android:name="com.heavygunner.nativeprobe"', 2),
    ('com.com2us.HG.permission.C2D_MESSAGE', 'com.heavygunner.nativeprobe.permission.C2D_MESSAGE', 2),
)
manifest = source_manifest
for old, new, expected_count in manifest_replacements:
    if manifest.count(old) != expected_count:
        raise SystemExit(f"Unexpected manifest occurrence count for {old!r}")
    manifest = manifest.replace(old, new)
if 'package="com.heavygunner.nativeprobe"' not in manifest or 'package="com.com2us.HG"' in manifest:
    raise SystemExit("Diagnostic manifest package isolation check failed")

with TemporaryDirectory(prefix="heavygunner-process-timer-") as temporary:
    temporary_project = Path(temporary) / "project"
    copytree(BASE_PROJECT, temporary_project)
    (temporary_project / "AndroidManifest.xml").write_text(manifest)
    (temporary_project / "lib/armeabi/libgame.so").write_bytes(image)
    subprocess.run(
        ["java", "-jar", ".tools/apktool_3.0.3.jar", "b", str(temporary_project), "-o", str(UNSIGNED_APK)],
        check=True,
    )

subprocess.run(
    [
        "jarsigner", "-sigalg", "SHA256withRSA", "-digestalg", "SHA-256",
        "-keystore", str(KEYSTORE), "-storepass:file", str(PASSWORD_FILE),
        "-keypass:file", str(PASSWORD_FILE), "-signedjar", str(SIGNED_APK),
        str(UNSIGNED_APK), "native-probe",
    ],
    check=True,
    stdout=subprocess.DEVNULL,
)
SIGNED_APK.chmod(0o600)
if sha256(SIGNED_APK) == EXPECTED_BASELINE_APK_SHA256:
    raise SystemExit("Diagnostic APK unexpectedly matches the baseline APK")
print(f"Built isolated diagnostic APK: {SIGNED_APK}")
print(f"Package: com.heavygunner.nativeprobe (user 0 only)")
print(f"Pristine library SHA-256: {base_hash}")
print(f"Diagnostic library SHA-256: {patched_hash}")
print(f"Diagnostic APK SHA-256: {sha256(SIGNED_APK)}")

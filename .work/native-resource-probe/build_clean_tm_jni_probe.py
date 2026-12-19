#!/usr/bin/env python3
"""Build a pristine-source APK with only the isolated native JNI/timer changes."""
import hashlib
import subprocess
from pathlib import Path
from shutil import copytree
from tempfile import TemporaryDirectory

ROOT = Path(".work/native-resource-probe")
BASE_PROJECT = Path(".work/android13-compat")
PATCHED_LIBRARY = ROOT / "libgame-clean-tm-jni-probe.so"
BASE_LIBRARY = BASE_PROJECT / "lib/armeabi/libgame.so"
BASE_LOGO = BASE_PROJECT / "assets/common/game_res/Logo.png.jpg"
UNSIGNED_APK = ROOT / "HeavyGunner3D-native-pristine-tm-jni-unsigned.apk"
SIGNED_APK = ROOT / "HeavyGunner3D-native-pristine-tm-jni-probe.apk"
KEYSTORE = ROOT / "native-probe.keystore"
PASSWORD_FILE = ROOT / ".signing-pass"
EXPECTED_BASE_LIBRARY_SHA256 = "b14dd29ab8be902801802b1758f6f6d3caa82e02cd6760780db925bdfd360e37"
EXPECTED_LOGO_SHA256 = "752f6b4f565fdb5985162a1bdd5e069c96c9fe17f870c1275a87c969bc15dc2e"
EXPECTED_PATCHED_LIBRARY_SHA256 = "dd9db9bd5658585934ec18cea42adfcfe3d405b74838894b3a177c566b689fec"

if not BASE_PROJECT.is_dir() or not BASE_LIBRARY.is_file() or not BASE_LOGO.is_file():
    raise SystemExit("The pristine Android compatibility project is missing")
if not PATCHED_LIBRARY.is_file():
    raise SystemExit(f"Patched library is missing: {PATCHED_LIBRARY}")
if not KEYSTORE.is_file() or not PASSWORD_FILE.is_file():
    raise SystemExit("Local probe signing material is missing")
if UNSIGNED_APK.exists() or SIGNED_APK.exists():
    raise SystemExit("Refusing to overwrite an existing pristine-probe APK")

base_library_hash = hashlib.sha256(BASE_LIBRARY.read_bytes()).hexdigest()
logo_hash = hashlib.sha256(BASE_LOGO.read_bytes()).hexdigest()
patched_hash = hashlib.sha256(PATCHED_LIBRARY.read_bytes()).hexdigest()
if base_library_hash != EXPECTED_BASE_LIBRARY_SHA256:
    raise SystemExit(f"Unexpected pristine native library: {base_library_hash}")
if logo_hash != EXPECTED_LOGO_SHA256:
    raise SystemExit(f"Unexpected source logo asset: {logo_hash}")
if patched_hash != EXPECTED_PATCHED_LIBRARY_SHA256:
    raise SystemExit(f"Unexpected patched native library: {patched_hash}")

source_manifest = (BASE_PROJECT / "AndroidManifest.xml").read_text()
if 'package="com.com2us.HG"' not in source_manifest:
    raise SystemExit("Unexpected source APK package; refusing to repack")
if 'android:targetSdkVersion="22"' not in source_manifest:
    raise SystemExit("Unexpected base target SDK; refusing to build")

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
if 'package="com.heavygunner.nativeprobe"' not in manifest:
    raise SystemExit("Isolated package transformation failed")

for smali in BASE_PROJECT.rglob("*.smali"):
    text = smali.read_text(errors="ignore")
    markers = (
        "HGAssetProbe",
        "HGDirectAssetProbe",
        "HGExternalProbe",
        "HGRendererProbe",
        "HGJNI",
        "HGImage",
        "CreateImageEx",
    )
    if any(marker in text for marker in markers):
        raise SystemExit(f"Unexpected Java/DEX diagnostic wrapper in {smali}")

with TemporaryDirectory(prefix="heavygunner-pristine-tm-jni-") as temporary:
    temporary_project = Path(temporary) / "project"
    copytree(BASE_PROJECT, temporary_project)
    (temporary_project / "AndroidManifest.xml").write_text(manifest)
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
print(f"Built pristine-source diagnostic APK: {SIGNED_APK}")
print(f"Base library SHA-256: {base_library_hash}")
print(f"Original Logo asset SHA-256: {logo_hash}")
print(f"Patched native library SHA-256: {patched_hash}")

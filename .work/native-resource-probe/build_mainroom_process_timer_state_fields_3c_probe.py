#!/usr/bin/env python3
"""Replace only the native library in the previously title-reaching probe APK."""
import hashlib
import subprocess
import zipfile
from pathlib import Path

ROOT = Path(".work/native-resource-probe")
TEMPLATE_APK = ROOT / "HeavyGunner3D-native-mainroom-state-fields-3c-probe.apk"
PATCHED_LIBRARY = ROOT / "libgame-mainroom-process-timer-state-fields-3c-probe.so"
UNSIGNED_APK = ROOT / "HeavyGunner3D-native-mainroom-process-timer-state-fields-3c-unsigned.apk"
SIGNED_APK = ROOT / "HeavyGunner3D-native-mainroom-process-timer-state-fields-3c-probe.apk"
DECODED_TEMPLATE = ROOT / "verify-mainroom-state-fields-3c"
KEYSTORE = ROOT / "native-probe.keystore"
PASSWORD_FILE = ROOT / ".signing-pass"
LIBRARY_MEMBER = "lib/armeabi/libgame.so"
EXPECTED_TEMPLATE_APK_SHA256 = "ac2a82a2935882e01dda2c858c56f169e393e96479591d6375ce419d5b1651fa"
EXPECTED_TEMPLATE_LIBRARY_SHA256 = "b379cb483e378b9f4805c82cb3764b3d67252b5e5f4e5b35da5cd1043f6a45f8"
EXPECTED_PATCHED_LIBRARY_SHA256 = "0162075dfd52b373c70e53e78385810607aa86f81fcb8363504ef31eaf9b0532"
EXPECTED_MANIFEST_MEMBER_SHA256 = "769329df0f9e41c6460fbed2d671b4c6664128d8d508191417aa4e5f03869a13"
EXPECTED_DEX_SHA256 = "f6a95d526ff5e87f5d21a6844267a34d2434866f394664c3ca575f18f1059140"


def sha256(data):
    return hashlib.sha256(data).hexdigest()


def is_signature_file(name):
    if not name.upper().startswith("META-INF/"):
        return False
    leaf = name.rsplit("/", 1)[-1].upper()
    return leaf == "MANIFEST.MF" or leaf.startswith("SIG-") or leaf.endswith((".SF", ".RSA", ".DSA", ".EC"))


for required in (TEMPLATE_APK, PATCHED_LIBRARY, KEYSTORE, PASSWORD_FILE):
    if not required.is_file():
        raise SystemExit(f"Required input is missing: {required}")
for output in (UNSIGNED_APK, SIGNED_APK):
    if output.exists():
        raise SystemExit(f"Refusing to overwrite existing output: {output}")
if sha256(TEMPLATE_APK.read_bytes()) != EXPECTED_TEMPLATE_APK_SHA256:
    raise SystemExit("Known title-reaching template APK hash changed")
if sha256(PATCHED_LIBRARY.read_bytes()) != EXPECTED_PATCHED_LIBRARY_SHA256:
    raise SystemExit("Corrected timer ELF hash changed")

manifest_path = DECODED_TEMPLATE / "AndroidManifest.xml"
apktool_path = DECODED_TEMPLATE / "apktool.yml"
if not manifest_path.is_file() or not apktool_path.is_file():
    raise SystemExit("Decoded title-reaching APK identity metadata is missing")
manifest_text = manifest_path.read_text()
apktool_text = apktool_path.read_text()
if 'package="com.heavygunner.nativeprobe"' not in manifest_text or 'android:name="com.com2us.HG.MainActivityGoogle"' not in manifest_text:
    raise SystemExit("Template manifest package/launcher identity is unexpected")
if "targetSdkVersion: 22" not in apktool_text:
    raise SystemExit("Template target SDK is unexpected")

with zipfile.ZipFile(TEMPLATE_APK, "r") as source:
    members = source.namelist()
    if len(members) != len(set(members)):
        raise SystemExit("Template APK contains duplicate member names")
    if not {"AndroidManifest.xml", "classes.dex", LIBRARY_MEMBER}.issubset(members):
        raise SystemExit("Template APK is missing a required member")
    original_manifest = source.read("AndroidManifest.xml")
    original_dex = source.read("classes.dex")
    original_library = source.read(LIBRARY_MEMBER)
    if sha256(original_manifest) != EXPECTED_MANIFEST_MEMBER_SHA256:
        raise SystemExit("Template compiled manifest hash changed")
    if sha256(original_dex) != EXPECTED_DEX_SHA256 or b"HGEventArgs" not in original_dex:
        raise SystemExit("Template DEX identity/logger check failed")
    if sha256(original_library) != EXPECTED_TEMPLATE_LIBRARY_SHA256:
        raise SystemExit("Template APK does not embed the title-reaching state-fields ELF")

    patched_library = PATCHED_LIBRARY.read_bytes()
    with zipfile.ZipFile(UNSIGNED_APK, "w") as output:
        for info in source.infolist():
            if is_signature_file(info.filename):
                continue
            data = patched_library if info.filename == LIBRARY_MEMBER else source.read(info.filename)
            output.writestr(info, data)

with zipfile.ZipFile(UNSIGNED_APK, "r") as unsigned:
    if unsigned.read("AndroidManifest.xml") != original_manifest:
        raise SystemExit("Unsigned APK manifest differs from title-reaching template")
    if unsigned.read("classes.dex") != original_dex:
        raise SystemExit("Unsigned APK DEX differs from title-reaching template")
    if sha256(unsigned.read(LIBRARY_MEMBER)) != EXPECTED_PATCHED_LIBRARY_SHA256:
        raise SystemExit("Unsigned APK does not embed the corrected timer ELF")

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
subprocess.run(["jarsigner", "-verify", str(SIGNED_APK)], check=True)

with zipfile.ZipFile(SIGNED_APK, "r") as signed:
    if signed.read("AndroidManifest.xml") != original_manifest:
        raise SystemExit("Signed APK manifest differs from title-reaching template")
    if signed.read("classes.dex") != original_dex:
        raise SystemExit("Signed APK DEX differs from title-reaching template")
    if sha256(signed.read(LIBRARY_MEMBER)) != EXPECTED_PATCHED_LIBRARY_SHA256:
        raise SystemExit("Signed APK native library hash mismatch")

print(f"Built: {SIGNED_APK}")
print(f"Template APK SHA-256: {EXPECTED_TEMPLATE_APK_SHA256}")
print(f"Template ELF SHA-256: {EXPECTED_TEMPLATE_LIBRARY_SHA256}")
print(f"Embedded timer ELF SHA-256: {EXPECTED_PATCHED_LIBRARY_SHA256}")
print(f"Manifest SHA-256 (unchanged): {EXPECTED_MANIFEST_MEMBER_SHA256}")
print(f"DEX SHA-256 (unchanged, HGEventArgs present): {EXPECTED_DEX_SHA256}")
print(f"Diagnostic APK SHA-256: {sha256(SIGNED_APK.read_bytes())}")

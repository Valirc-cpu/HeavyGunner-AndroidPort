#!/usr/bin/env python3
"""Build an isolated callback-state diagnostic APK.

The APK combines the validated native gate logger, callback-boundary state
snapshots including field +0x3c, and Java nativeEvent argument logging. It is diagnostic only.
"""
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
PATCHED_LIBRARY = ROOT / "libgame-mainroom-state-fields-3c-probe.so"
UNSIGNED_APK = ROOT / "HeavyGunner3D-native-mainroom-state-fields-3c-unsigned.apk"
SIGNED_APK = ROOT / "HeavyGunner3D-native-mainroom-state-fields-3c-probe.apk"
RENDERER = "smali/com/com2us/wrapper/WrapperRenderer.smali"
KEYSTORE = ROOT / "native-probe.keystore"
PASSWORD_FILE = ROOT / ".signing-pass"
EXPECTED_BASE_LIBRARY_SHA256 = "b14dd29ab8be902801802b1758f6f6d3caa82e02cd6760780db925bdfd360e37"
EXPECTED_LOGO_SHA256 = "752f6b4f565fdb5985162a1bdd5e069c96c9fe17f870c1275a87c969bc15dc2e"
EXPECTED_PATCHED_LIBRARY_SHA256 = "b379cb483e378b9f4805c82cb3764b3d67252b5e5f4e5b35da5cd1043f6a45f8"


def sha256(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


for required in (BASE_PROJECT, BASE_LIBRARY, BASE_LOGO, PATCHED_LIBRARY, KEYSTORE, PASSWORD_FILE):
    if not required.exists():
        raise SystemExit(f"Required probe input is missing: {required}")
for output in (UNSIGNED_APK, SIGNED_APK):
    if output.exists():
        raise SystemExit(f"Refusing to overwrite existing output: {output}")

base_hash = sha256(BASE_LIBRARY)
logo_hash = sha256(BASE_LOGO)
patched_hash = sha256(PATCHED_LIBRARY)
if base_hash != EXPECTED_BASE_LIBRARY_SHA256:
    raise SystemExit(f"Unexpected pristine library SHA-256: {base_hash}")
if logo_hash != EXPECTED_LOGO_SHA256:
    raise SystemExit(f"Unexpected source logo SHA-256: {logo_hash}")
if patched_hash != EXPECTED_PATCHED_LIBRARY_SHA256:
    raise SystemExit(f"Unexpected native gate probe SHA-256: {patched_hash}")

image = PATCHED_LIBRARY.read_bytes()
if image[:4] != b"\x7fELF" or struct.unpack_from("<H", image, 18)[0] != 40:
    raise SystemExit("Input is not an ARM ELF; refusing to package")

source_manifest = (BASE_PROJECT / "AndroidManifest.xml").read_text()
if 'package="com.com2us.HG"' not in source_manifest:
    raise SystemExit("Unexpected source APK package; refusing to repack")
if 'android:targetSdkVersion="22"' not in source_manifest:
    raise SystemExit("Unexpected source target SDK; refusing to repack")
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

for smali in BASE_PROJECT.rglob("*.smali"):
    text = smali.read_text(errors="ignore")
    markers = ("HGAssetProbe", "HGDirectAssetProbe", "HGExternalProbe", "HGRendererProbe", "HGJNI", "HGImage", "CreateImageEx")
    if any(marker in text for marker in markers):
        raise SystemExit(f"Unexpected Java/DEX diagnostic code in pristine source: {smali}")

renderer_path = BASE_PROJECT / RENDERER
renderer = renderer_path.read_text()
old_dispatch = """    invoke-virtual {v1}, Lcom/com2us/wrapper/EventItem;->getTouchCount()I

    move-result v7

    invoke-static {v4, v5, v6, v7}, Lcom/com2us/wrapper/WrapperRenderer;->nativeEvent(IIII)V
"""
new_dispatch = """    invoke-virtual {v1}, Lcom/com2us/wrapper/EventItem;->getTouchCount()I

    move-result v7

    const-string v0, \\"HGEventArgs\\"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, \\"nativeEvent type=\\"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, \\" p1=\\"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, \\" p2=\\"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, \\" touchCount=\\"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-static {v4, v5, v6, v7}, Lcom/com2us/wrapper/WrapperRenderer;->nativeEvent(IIII)V
"""
new_dispatch = new_dispatch.replace(chr(92), "")
if renderer.count(old_dispatch) != 1:
    raise SystemExit("Could not uniquely identify the pristine nativeEvent dispatch")
renderer = renderer.replace(old_dispatch, new_dispatch)

with TemporaryDirectory(prefix="heavygunner-mainroom-event-") as temporary:
    temporary_project = Path(temporary) / "project"
    copytree(BASE_PROJECT, temporary_project)
    (temporary_project / "AndroidManifest.xml").write_text(manifest)
    (temporary_project / RENDERER).write_text(renderer)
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
print(f"Built isolated callback state-field+0x3c probe: {SIGNED_APK}")
print(f"Pristine source library SHA-256: {base_hash}")
print(f"Native state-field+0x3c logger library SHA-256: {patched_hash}")
print("Java nativeEvent argument logger included")
print(f"Source logo SHA-256: {logo_hash}")

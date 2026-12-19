#!/usr/bin/env python3
"""Build an isolated native probe for MainRoom callback arguments.

Starting from the verified JNI/timer diagnostic library, redirect only the
STATE_MAINROOM_KeyPress CS_knlPrintk call to CS_knlPrintk_Debug. This exposes
its existing event/x/y format through Android logcat without changing routing.
"""
from pathlib import Path
import hashlib
import struct
import subprocess
from shutil import copytree
from tempfile import TemporaryDirectory

ROOT = Path(".work/native-resource-probe")
BASE_PROJECT = Path(".work/android13-compat")
BASE_LIBRARY = BASE_PROJECT / "lib/armeabi/libgame.so"
BASE_LOGO = BASE_PROJECT / "assets/common/game_res/Logo.png.jpg"
PATCHED_LIBRARY = ROOT / "libgame-clean-tm-jni-probe.so"
OUTPUT_LIBRARY = ROOT / "libgame-mainroom-event-args-probe.so"
UNSIGNED_APK = ROOT / "HeavyGunner3D-native-mainroom-event-args-unsigned.apk"
SIGNED_APK = ROOT / "HeavyGunner3D-native-mainroom-event-args-probe.apk"
RENDERER = "smali/com/com2us/wrapper/WrapperRenderer.smali"
KEYSTORE = ROOT / "native-probe.keystore"
PASSWORD_FILE = ROOT / ".signing-pass"
EXPECTED_BASE_LIBRARY_SHA256 = "b14dd29ab8be902801802b1758f6f6d3caa82e02cd6760780db925bdfd360e37"
EXPECTED_LOGO_SHA256 = "752f6b4f565fdb5985162a1bdd5e069c96c9fe17f870c1275a87c969bc15dc2e"
EXPECTED_PATCHED_LIBRARY_SHA256 = "dd9db9bd5658585934ec18cea42adfcfe3d405b74838894b3a177c566b689fec"
CALLSITE = 0x3A512
CALLSITE_EXPECTED = bytes.fromhex("30f009fe")
DEBUG_PRINTER = 0x6B65C


def sha256(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def thumb_bl(at, target):
    delta = target - (at + 4)
    if delta & 1 or not -(1 << 24) <= delta < (1 << 24):
        raise ValueError(f"Thumb BL out of range/alignment: {at:#x} -> {target:#x}")
    encoded = delta & 0x01FFFFFF
    sign = (encoded >> 24) & 1
    i1 = (encoded >> 23) & 1
    i2 = (encoded >> 22) & 1
    j1 = 1 ^ (i1 ^ sign)
    j2 = 1 ^ (i2 ^ sign)
    first = 0xF000 | (sign << 10) | ((encoded >> 12) & 0x3FF)
    second = 0xD000 | (j1 << 13) | (j2 << 11) | ((encoded >> 1) & 0x7FF)
    return struct.pack("<HH", first, second)


for required in (BASE_PROJECT, BASE_LIBRARY, BASE_LOGO, PATCHED_LIBRARY, KEYSTORE, PASSWORD_FILE):
    if not required.exists():
        raise SystemExit(f"Required probe input is missing: {required}")
for output in (OUTPUT_LIBRARY, UNSIGNED_APK, SIGNED_APK):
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
    raise SystemExit(f"Unexpected JNI/timer library SHA-256: {patched_hash}")

image = bytearray(PATCHED_LIBRARY.read_bytes())
if image[:4] != b"\x7fELF" or struct.unpack_from("<H", image, 18)[0] != 40:
    raise SystemExit("Input is not an ARM ELF; refusing to patch")
if image[CALLSITE:CALLSITE + 4] != CALLSITE_EXPECTED:
    raise SystemExit("Unexpected MainRoom printk callsite; refusing to patch")
image[CALLSITE:CALLSITE + 4] = thumb_bl(CALLSITE, DEBUG_PRINTER)
OUTPUT_LIBRARY.write_bytes(image)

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
print(f"Built isolated MainRoom event probe: {SIGNED_APK}")
print(f"Pristine library SHA-256: {base_hash}")
print(f"Base JNI/timer probe library SHA-256: {patched_hash}")
print(f"Diagnostic library SHA-256: {hashlib.sha256(image).hexdigest()}")
print(f"Patched only 0x{CALLSITE:x}: CS_knlPrintk -> CS_knlPrintk_Debug (0x{DEBUG_PRINTER:x})")
print(f"Source logo SHA-256: {logo_hash}")

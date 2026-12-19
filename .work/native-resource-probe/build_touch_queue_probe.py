#!/usr/bin/env python3
"""Build a temporary Java touch-routing probe on the pristine native test APK."""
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
TOUCH_HANDLER = "smali/com/com2us/wrapper/WrapperEventHandler.smali"
RENDERER = "smali/com/com2us/wrapper/WrapperRenderer.smali"
UNSIGNED_APK = ROOT / "HeavyGunner3D-native-touch-queue-unsigned.apk"
SIGNED_APK = ROOT / "HeavyGunner3D-native-touch-queue-probe.apk"
KEYSTORE = ROOT / "native-probe.keystore"
PASSWORD_FILE = ROOT / ".signing-pass"
EXPECTED_BASE_LIBRARY_SHA256 = "b14dd29ab8be902801802b1758f6f6d3caa82e02cd6760780db925bdfd360e37"
EXPECTED_LOGO_SHA256 = "752f6b4f565fdb5985162a1bdd5e069c96c9fe17f870c1275a87c969bc15dc2e"

if not BASE_PROJECT.is_dir() or not PATCHED_LIBRARY.is_file():
    raise SystemExit("Pristine project or patched native library is missing")
if not KEYSTORE.is_file() or not PASSWORD_FILE.is_file():
    raise SystemExit("Local probe signing material is missing")
if UNSIGNED_APK.exists() or SIGNED_APK.exists():
    raise SystemExit("Refusing to overwrite an existing touch-queue APK")
if hashlib.sha256(BASE_LIBRARY.read_bytes()).hexdigest() != EXPECTED_BASE_LIBRARY_SHA256:
    raise SystemExit("Unexpected pristine native library")
if hashlib.sha256(BASE_LOGO.read_bytes()).hexdigest() != EXPECTED_LOGO_SHA256:
    raise SystemExit("Unexpected source logo asset")

manifest_path = BASE_PROJECT / "AndroidManifest.xml"
manifest = manifest_path.read_text()
manifest_replacements = (
    ('package="com.com2us.HG"', 'package="com.heavygunner.nativeprobe"', 1),
    ('android:name=".MainActivityGoogle"', 'android:name="com.com2us.HG.MainActivityGoogle"', 1),
    ('android:name="com.com2us.HG"', 'android:name="com.heavygunner.nativeprobe"', 2),
    ('com.com2us.HG.permission.C2D_MESSAGE', 'com.heavygunner.nativeprobe.permission.C2D_MESSAGE', 2),
)
for old, new, expected_count in manifest_replacements:
    if manifest.count(old) != expected_count:
        raise SystemExit(f"Unexpected manifest occurrence count for {old!r}")
    manifest = manifest.replace(old, new)

for smali in BASE_PROJECT.rglob("*.smali"):
    text = smali.read_text(errors="ignore")
    if any(marker in text for marker in ("HGAssetProbe", "HGRendererProbe", "HGJNI", "HGImage")):
        raise SystemExit(f"Unexpected preexisting logger in pristine source: {smali}")

handler_path = BASE_PROJECT / TOUCH_HANDLER
handler = handler_path.read_text()
old_handler = """.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, \"v\"    # Landroid/view/View;
    .param p2, \"event\"    # Landroid/view/MotionEvent;

    .prologue
    .line 366
    iget-boolean v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->holdEvent:Z
"""
new_handler = """.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 5
    .param p1, \"v\"    # Landroid/view/View;
    .param p2, \"event\"    # Landroid/view/MotionEvent;

    .prologue
    .line 366
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    float-to-int v2, v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, \"action=\"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, \" x=\"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, \" y=\"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->holdEvent:Z

    const-string v4, \" hold=\"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, \"HGTouchProbe\"

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iget-boolean v0, p0, Lcom/com2us/wrapper/WrapperEventHandler;->holdEvent:Z
"""
if handler.count(old_handler) != 1:
    raise SystemExit("Could not uniquely identify the pristine onTouch entry")
handler = handler.replace(old_handler, new_handler)
old_queue_log = """    invoke-virtual {v0, p1, p2}, Lcom/com2us/wrapper/WrapperEventHandler$CustomTouchListener;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v0

    goto :goto_0
"""
new_queue_log = """    invoke-virtual {v0, p1, p2}, Lcom/com2us/wrapper/WrapperEventHandler$CustomTouchListener;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v0

    move v1, v0

    iget-object v2, p0, Lcom/com2us/wrapper/WrapperEventHandler;->eventQueue:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, \"handled=\"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, \" queue=\"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, \"HGTouchProbe\"

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    move v0, v1

    goto :goto_0
"""
if handler.count(old_queue_log) != 1:
    raise SystemExit("Could not uniquely identify the touch-handler queue return")
handler = handler.replace(old_queue_log, new_queue_log)

renderer_path = BASE_PROJECT / RENDERER
renderer = renderer_path.read_text()
old_dispatch = """    invoke-virtual {v1}, Lcom/com2us/wrapper/EventItem;->getTouchCount()I

    move-result v7

    invoke-static {v4, v5, v6, v7}, Lcom/com2us/wrapper/WrapperRenderer;->nativeEvent(IIII)V
"""
new_dispatch = """    invoke-virtual {v1}, Lcom/com2us/wrapper/EventItem;->getTouchCount()I

    move-result v7

    const-string v0, \"HGTouchProbe\"

    const-string v2, \"nativeEvent dispatch\"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-static {v4, v5, v6, v7}, Lcom/com2us/wrapper/WrapperRenderer;->nativeEvent(IIII)V
"""
if renderer.count(old_dispatch) != 1:
    raise SystemExit("Could not uniquely identify the nativeEvent dispatch site")
renderer = renderer.replace(old_dispatch, new_dispatch)
old_queue_gate = """    :cond_2
    iget-boolean v4, p0, Lcom/com2us/wrapper/WrapperRenderer;->isPaused:Z
"""
new_queue_gate = """    :cond_2
    const-string v0, \"HGTouchProbe\"

    const-string v2, \"process queue nonempty\"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iget-boolean v4, p0, Lcom/com2us/wrapper/WrapperRenderer;->isPaused:Z
"""
if renderer.count(old_queue_gate) != 1:
    raise SystemExit("Could not uniquely identify the renderer event-queue gate")
renderer = renderer.replace(old_queue_gate, new_queue_gate)

with TemporaryDirectory(prefix="heavygunner-touch-queue-") as temporary:
    temporary_project = Path(temporary) / "project"
    copytree(BASE_PROJECT, temporary_project)
    (temporary_project / "AndroidManifest.xml").write_text(manifest)
    (temporary_project / TOUCH_HANDLER).write_text(handler)
    (temporary_project / RENDERER).write_text(renderer)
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
print(f"Built isolated touch queue probe: {SIGNED_APK}")

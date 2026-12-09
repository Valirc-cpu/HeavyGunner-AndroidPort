#!/usr/bin/env python3
"""Build and sign the temporary renderer instrumentation APK."""
from pathlib import Path
import subprocess

root = Path(".work/native-resource-probe")
project = root / "project"
unsigned = root / "HeavyGunner3D-native-probe-unsigned.apk"
signed = root / "HeavyGunner3D-native-probe.apk"
keystore = root / "native-probe.keystore"
password = (root / ".signing-pass").read_text().strip()

subprocess.run(
    [
        "java",
        "-jar",
        ".tools/apktool_3.0.3.jar",
        "b",
        str(project),
        "-o",
        str(unsigned),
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
        str(keystore),
        "-storepass",
        password,
        "-keypass",
        password,
        "-signedjar",
        str(signed),
        str(unsigned),
        "native-probe",
    ],
    check=True,
    stdout=subprocess.DEVNULL,
)
signed.chmod(0o600)
print(f"Built diagnostic APK: {signed}")

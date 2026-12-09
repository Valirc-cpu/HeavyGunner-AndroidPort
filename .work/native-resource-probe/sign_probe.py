#!/usr/bin/env python3
"""Create an isolated temporary signing key and sign the diagnostic APK."""
from pathlib import Path
import secrets
import subprocess

ROOT = Path(".work/native-resource-probe")
KEYSTORE = ROOT / "native-probe.keystore"
PASSWORD_FILE = ROOT / ".signing-pass"
UNSIGNED = ROOT / "HeavyGunner3D-native-probe-unsigned.apk"
SIGNED = ROOT / "HeavyGunner3D-native-probe.apk"

if KEYSTORE.exists() or PASSWORD_FILE.exists():
    raise SystemExit("Refusing to reuse a partial or pre-existing temporary signing key")

password = secrets.token_urlsafe(32)
fd = PASSWORD_FILE.open("x")
try:
    fd.write(password)
finally:
    fd.close()
PASSWORD_FILE.chmod(0o600)

subprocess.run(
    [
        "keytool",
        "-genkeypair",
        "-alias",
        "native-probe",
        "-keyalg",
        "RSA",
        "-keysize",
        "2048",
        "-validity",
        "3650",
        "-dname",
        "CN=Heavy Gunner Native Probe",
        "-keystore",
        str(KEYSTORE),
        "-storepass",
        password,
        "-keypass",
        password,
        "-noprompt",
    ],
    check=True,
    stdout=subprocess.DEVNULL,
)
KEYSTORE.chmod(0o600)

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
        str(SIGNED),
        str(UNSIGNED),
        "native-probe",
    ],
    check=True,
    stdout=subprocess.DEVNULL,
)
SIGNED.chmod(0o600)
print(f"Signed diagnostic APK: {SIGNED}")

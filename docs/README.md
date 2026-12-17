# Dokumentasi Heavy Gunner 3D

Dokumen ini adalah titik masuk untuk agen yang melanjutkan reverse engineering dan rebuild APK Heavy Gunner 3D. **Baca laporan temuan sebelum menjalankan probe, mengubah APK, atau memasang build ke perangkat.**

## Dokumen utama

- [`reverse-engineering-findings.md`](reverse-engineering-findings.md) — temuan statis dan runtime, hash artefak, bug terbuka, validasi ADB, urutan langkah lanjutan, roadmap dan estimasi, serta handoff teknis.

Semua kesimpulan utama dicatat di laporan tersebut. Logcat mentah di `.work/native-resource-probe/*.log` sengaja tidak dilacak Git karena dapat memuat aktivitas aplikasi/perangkat lain. Jangan menyatakan klaim yang lebih kuat daripada bukti yang dicatat.

## Status terakhir

Per 17 Desember 2026, probe diagnostik berhasil membaca offset/length `Logo.png.jpg` dan `UI_loading_eng.png.jpg` setelah callback Java, dan kedua `CreateImageEx` berhasil. Proses tetap abort sekitar 1–2 detik kemudian karena Scudo `invalid chunk state` pada `TM_Run+118`. **Belum ada APK yang terbukti playable.** Lihat laporan utama untuk detail dan batas keyakinan.

## Batas aman uji perangkat

- Perangkat uji: Infinix Note 30 (`X6833B`), Android 14 / API 34. ADB sebelumnya terhubung; periksa ulang koneksi sebelum sesi baru.
- Semua eksperimen hanya untuk `com.heavygunner.nativeprobe`, user 0.
- Jangan memodifikasi, menimpa, menghapus, atau membersihkan data `com.com2us.HG`. Paket asli berada pada Guest user 10 yang berhenti.
- Jangan menjalankan `pm clear`. Setelah probe crash, pulihkan baseline probe dengan perintah berikut dari root repo:

  ```sh
  .tools/platform-tools/adb install --no-streaming -r --user 0 --bypass-low-target-sdk-block .work/native-resource-probe/HeavyGunner3D-native-probe.apk
  ```

- Baseline probe yang dipulihkan terakhir memiliki SHA-256 `5e2d80d8e580f83062411fbbdbba5d95e88c82bd6572fece7663734dd0ef17f4`. Verifikasi artefak sebelum menggunakannya; jangan menganggap file APK diagnostik sebagai rilis.
- Opsi `--bypass-low-target-sdk-block` hanya untuk pengujian lokal Android 14. Itu tidak memperbaiki runtime atau membuat APK siap distribusi.
- Jangan menonaktifkan `free()` atau melewati render sebagai perbaikan. Prioritas investigasi saat ini adalah mencari pemilik node timer invalid di `TM_Run+118`.

## Kriteria klaim selesai

Build/install berhasil tidak sama dengan kompatibel. Sebut game playable hanya setelah aplikasi memulai dengan stabil dan layar/menu serta interaksi gameplay benar-benar diuji di perangkat. APK repack juga ditandatangani dengan kunci berbeda dari Com2uS dan tidak dapat memperbarui instalasi resmi yang masih memakai signature asli.

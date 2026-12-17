# Dokumentasi Heavy Gunner 3D

Dokumen ini adalah titik masuk untuk agen yang melanjutkan reverse engineering dan rebuild APK Heavy Gunner 3D. **Baca laporan temuan sebelum menjalankan probe, mengubah APK, atau memasang build ke perangkat.**

## Dokumen utama

- [`reverse-engineering-findings.md`](reverse-engineering-findings.md) — temuan statis dan runtime, hash artefak, bug terbuka, validasi ADB, urutan langkah lanjutan, roadmap dan estimasi, serta handoff teknis.

Semua kesimpulan utama dicatat di laporan tersebut. Logcat mentah di `.work/native-resource-probe/*.log` sengaja tidak dilacak Git karena dapat memuat aktivitas aplikasi/perangkat lain. Jangan menyatakan klaim yang lebih kuat daripada bukti yang dicatat.

## Status terakhir

Per 17 Desember 2026, probe pristine dengan patch JNI/timer native mencapai title sekitar 20 detik, tetapi menu/gameplay belum teruji. Pada Android 14/API 34, `WrapperEventHandler.initialize(Z)` memilih `MultiTouchListener` karena `SDK_INT >= 5`; tap satu jari tercatat di Java sebagai event down/up `0x80000004`/`0x80000006`, bukan kode fallback `SingleTouchListener` `0x80000001`/`0x80000003`. `param1=1` adalah pointer-ID+1 dan `param2` mengemas koordinat hasil viewport dalam dua halfword. Trace native statis menunjukkan konversi event EX, tetapi probe gate callback belum menghasilkan marker native, jadi cabang popup/callback yang terjadi saat runtime masih belum diketahui. Screenshot setelah tap tetap `TAP SCREEN`. APK baseline probe telah dipulihkan dan hash perangkat cocok (`5e2d80d8…17f4`); `com.com2us.HG` tidak disentuh. **Belum ada APK yang terbukti playable.** Lihat laporan utama untuk bukti dan batas keyakinan.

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
- Jangan menonaktifkan `free()` atau melewati render sebagai perbaikan. Prioritas sekarang: uji hipotesis stale cursor pada hapus-head `TM_Run` di build bersih tanpa wrapper logger; bila Scudo tetap terjadi, instrumentasikan kepemilikan node dari `TM_Set` sampai `free()`.

## Kriteria klaim selesai

Build/install berhasil tidak sama dengan kompatibel. Sebut game playable hanya setelah aplikasi memulai dengan stabil dan layar/menu serta interaksi gameplay benar-benar diuji di perangkat. APK repack juga ditandatangani dengan kunci berbeda dari Com2uS dan tidak dapat memperbarui instalasi resmi yang masih memakai signature asli.

# Dokumentasi Heavy Gunner 3D

Dokumen ini adalah titik masuk untuk agen yang melanjutkan reverse engineering dan rebuild APK Heavy Gunner 3D. **Baca laporan temuan sebelum menjalankan probe, mengubah APK, atau memasang build ke perangkat.**

## Dokumen utama

- [`reverse-engineering-findings.md`](reverse-engineering-findings.md) — temuan statis dan runtime, hash artefak, bug terbuka, validasi ADB, urutan langkah lanjutan, roadmap dan estimasi, serta handoff teknis.

Semua kesimpulan utama dicatat di laporan tersebut. Logcat mentah di `.work/native-resource-probe/*.log` sengaja tidak dilacak Git karena dapat memuat aktivitas aplikasi/perangkat lain. Jangan menyatakan klaim yang lebih kuat daripada bukti yang dicatat.

## Status terakhir

Pada 2026-12-19, state-fields+0x3c probe menangkap satu tap eksplisit pada title: normalized down `(166,219)` masuk dengan `[mainroom+0x71]=0`, `[+4]=1`, `[+0x3d]=0`, `[+0x3c]=0`; keenam callback entry/return mempertahankan nilai tersebut, dan semua return `0`. Sampel `[+0x3c]` juga `0` saat event pra-tap terpisah mengubah `+4` dari `0` ke `1`; asal event itu tetap tidak diketahui. Verbose `monkey` mencatat `Switch` ke activity launcher dan `Events injected:1`, tanpa baris touch; jangan atribusikan event pra-tap ke tap eksplisit. Screenshot tetap title dan PID sehat; baseline dipulihkan dengan hash `5e2d80d8…17f4`, `com.com2us.HG` tidak disentuh. Analisis statis OFFLINE temuan 43–44 menunjukkan normalized-down state `1` no-op dan process state `1` mencapai tes `+0x20>999`, lalu hanya menuju `Set(6)` jika ambang tercapai. `RunAPP` dipasang timer setelah loader dan meng-dispatch MainRoom Process/Draw; `HG_GetRunTerm` adalah low-word delta tanpa satuan yang terbukti. Process state 6 secara kondisional menunjuk ke epilog Draw dengan frame berbeda (anomali statis, eksekusi runtime belum diketahui); Draw state 6 mengarah ke `HG_MENU_LIST_Draw`. Belum ada runtime capture timer/`+0x20` atau jalur dari state 1 ke state 27/28. Perilaku release, sumber event pra-tap, dan input yang dimaksud tetap belum diketahui. Follow-up temuan 45 memvalidasi hook timer secara statis, tetapi `monkey` launch probe baru crash native di jalur `DrawLogo` sebelum marker timer; tidak ada title, tap, atau runtime Process/state-6 evidence, dan baseline sudah dipulihkan. Lihat temuan 42–45; ini bukan bukti game playable.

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
- Jangan menonaktifkan `free()` atau melewati render sebagai perbaikan. Findings 42–44 menunjukkan normalized-down state `1` dan drag no-op; Process state `1` mencapai tes `[mainroom+0x20] > 999`, lalu hanya menuju `Set(6)` bila ambang terpenuhi. `HG_GetRunTerm` adalah low-word delta tanpa satuan yang terbukti; state-6 process route menuju epilog Draw secara statis, tetapi eksekusi/hasilnya belum diketahui. Screen transition statis memerlukan state `27/28` dan timer/guard terpisah. Belum ada runtime capture bahwa timeout terjadi atau state `1` mencapai `27/28`. Prioritas tersisa: identifikasi asal down pra-tap `0→1`, rekam accumulator/cadence `+0x20`, dan telusuri release pada state lain tanpa mengubah mapping. Satu tap mencatat byte `[mainroom+0x3c]=0` pada enam callback entry/return; itu tidak menetapkan semantik flag secara universal. Jika Scudo kembali, instrumentasikan kepemilikan node dari `TM_Set` sampai `free()`.

## Kriteria klaim selesai

Build/install berhasil tidak sama dengan kompatibel. Sebut game playable hanya setelah aplikasi memulai dengan stabil dan layar/menu serta interaksi gameplay benar-benar diuji di perangkat. APK repack juga ditandatangani dengan kunci berbeda dari Com2uS dan tidak dapat memperbarui instalasi resmi yang masih memakai signature asli.

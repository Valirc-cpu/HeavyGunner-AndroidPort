# Heavy Gunner 3D — temuan reverse engineering

- Tanggal pemeriksaan: 2026-12-17
- Target uji: Infinix Note 30 (`X6833B`), Android 14 / API 34
- Paket: `com.com2us.HG`, versi `1.0.8` (`versionCode=9`)

## Ringkasan

APK kompatibilitas dengan `targetSdk=22` dapat dipasang (dengan bypass kebijakan low-target Android 14), tetapi game belum terbukti playable. Temuan terbaru: probe JNI pasca-callback berhasil membaca offset/length yang benar untuk aset logo dan loading; kedua `CreateImageEx` mengembalikan sukses dengan output handle valid. Sekitar 1–2 detik kemudian proses tetap abort karena Scudo `invalid chunk state` di `TM_Run+118` saat node timer dibebaskan. Menaikkan `targetSdk` ke 23 atau lebih juga belum mungkin tanpa menangani `DT_TEXTREL` di `libgame.so`.

**Status:** belum ada build yang terbukti berfungsi. APK legacy `HeavyGunner3D-InfinixNote30-Android14-legacy.apk` tetap terpasang; eksperimen berjalan hanya pada package terpisah `com.heavygunner.nativeprobe`. Jangan gunakan APK probe atau patch eksperimental sebagai rilis.

## Artefak dan integritas

- APK sumber: `00734-HeavyGunner3D-v1.0.8.apk`
- SHA-256 APK sumber yang diverifikasi: `23cf7eff18c24f09947126d863fa5e27805787d32255d68f2909454461728873`
- APK legacy yang diuji: `HeavyGunner3D-InfinixNote30-Android14-legacy.apk`
- Repack hanya mengubah DEX atau manifest seperlunya; APK asli tetap tidak berubah.
- APK repack ditandatangani dengan kunci lokal. Tanda tangan tersebut **bukan** tanda tangan Com2uS.
- Kunci penandatanganan dan APK tidak disimpan di Git.
- APK baseline probe yang saat ini dipulihkan pada perangkat: SHA-256 `5e2d80d8e580f83062411fbbdbba5d95e88c82bd6572fece7663734dd0ef17f4`. Ini bukan APK release.

## Temuan terkonfirmasi

1. APK memuat library native 32-bit ARM (`armeabi`), termasuk `libgame.so`.
2. Build kompatibilitas dengan `targetSdk=22` berhasil dipasang pada perangkat uji Android 14. Package manager melaporkan `minSdk=7`, `targetSdk=22`, dan `versionName=1.0.8`.
3. Saat dijalankan, build legacy crash dengan `SIGSEGV` pada `libgame.so+0x65408`, simbol `CSOGL_grpGetImageFrameBuffer`. Backtrace melewati `CSOGL_grpDrawImage`, `CS_grpDrawImage`, dan `DrawLogo`.
4. Instruksi pada fungsi crash membaca pointer dari alamat nol. Ini mengonfirmasi null dereference saat gambar logo dirender; asal nilai null belum terbukti.
5. Untuk build dengan `targetSdk >= 23`, Android 14 menolak memuat `libgame.so` karena dynamic text relocations (`DT_TEXTREL`). Mengubah target SDK saja tidak menyelesaikan crash dan justru menggagalkan pemuatan library.
6. APK memiliki aset `assets/common/game_res/Logo.png.jpg`. Entri ZIP-nya disimpan tanpa kompresi, dan kode Java menetapkan `GAME_ASSETS_PATH="common/game_res"` serta akhiran `.jpg`.
7. Instrumentasi Java pada `WrapperJinterface.GetFileDescriptor` benar-benar terpanggil untuk `common/game_res/UI_loading_eng.png.jpg`. `AssetManager.openFd()` berhasil, dan array hasil callback berisi offset positif serta panjang `92,256` byte; nilai offset contoh yang terekam adalah `33,775,174` byte. Flag `closeFDdirectly` yang diterima adalah `true` pada jalur logo eksternal dan callback aset.
8. Probe `open@plt` pada `File::Open` (`0x6f79e`) merekam pembukaan sukses: file eksternal `/sdcard/Android/data/com.heavygunner.nativeprobe/files/Logo.png` menghasilkan descriptor positif, dan aset APK membuka `base.apk` dengan descriptor positif. Jadi file/path dapat ditemukan dan `open()` tidak gagal.
9. Probe sebelum `ParseOffsetAndLengthAndPath` (`0x6f7d6`) merekam string native aktual `@0|0|<jalur>/base.apk`, meskipun callback Java melaporkan offset dan panjang positif. Parser (`0x6ecb8`) mengembalikan offset `0` dan length `0`. Ini membuktikan nilai hilang sebelum parser, bukan akibat kegagalan `open()`.
10. `File::GetLength() const` (`0x6ed90`) membaca field `File+0x110`. Pada runtime nilainya `0` untuk file logo eksternal maupun aset APK. `ResourceManager::Add(char const*, unsigned long*)` (`0x71840`) mengambil nilai itu dan menulisnya ke pointer ukuran yang digunakan `LoadFile`; probe `LoadImage` kemudian merekam `CreateImageEx ret=fffffffa ... size=0` sebelum render logo mengalami null dereference.
11. Jalur statis `File::Open` hanya mengisi field offset/length dari string khusus `@offset|length|path`. Untuk path file biasa seperti logo eksternal, field length tidak diisi oleh cabang tersebut; `ResourceManager::Add` tetap memakai `GetLength()` sebagai ukuran output. Ini merupakan masalah terpisah untuk aset eksternal, selain hilangnya nilai offset/length pada jalur JNI aset APK.
12. Disassembly ARM menunjukkan `jGetFileDescriptorEx` (`0x52144`) membuat `int[2]`, memanggil `GetIntArrayElements` (JNI table slot 187) sebelum callback Java, menyimpan pointer buffer di context `+0x70`, lalu sesudah callback menyalin dua nilai dari buffer itu ke output native. Callback smali memiliki signature `GetFileDescriptor(String, int[], boolean)` dan Java terbukti menulis offset/length positif ke array, sedangkan native masih membentuk `@0|0|...`. Karena JNI boleh mengembalikan salinan dari `GetIntArrayElements`, buffer yang diperoleh sebelum callback dapat tidak mencerminkan perubahan yang dibuat Java ke objek array. Ini tetap hipotesis akar masalah; mode salinan ART pada kejadian tersebut belum teramati langsung. Disassembly juga menunjukkan global reference `jintArray` ditempatkan pada argumen stack `[sp]` sebelum callback.
13. Probe RX-gap 2026-12-17 mencapai trampoline setelah callback dan mencatat `env=0xee28e3e0`, kandidat handle array `0x3386`, dan output `0xdef06f64`. Pemanggilan `GetIntArrayRegion` (slot JNI 203) lalu mengalami `SIGSEGV` di ART, fault `0x18`, pada `GetIntArrayRegion+692`; backtrace dua frame tercatat di `.work/native-resource-probe/jni-region-rxgap-run.log` (logcat mentah ini sengaja tidak dimasukkan ke Git karena memuat proses aplikasi lain). Disassembly ART pada `Thread::SetState+24` menunjukkan tombstone dengan `r5=0x18` sebagai `this` dan `r4=0x65` sebagai state; dereference objek thread itu cocok dengan fault `0x18`. Ini mempersempit crash ke state/thread handoff di ART, tetapi belum membuktikan apakah pemicunya JNIEnv, ABI/stack trampoline, atau handle array. Jadi pemanggilan JNI tersebut belum menjadi perbaikan; nilai `0x3386` sendiri tidak membuktikan handle invalid. Audit juga menemukan trampoline pertama tidak menyimpan `LR`; varian kedua menyimpannya tetapi setelah 15 detik belum mencatat callback maupun `nativeInit returned`. Varian itu dihentikan dan APK probe baseline dipasang kembali. Probe ketiga hanya mencatat argumen lalu mengulang salinan buffer baseline tanpa memanggil `GetIntArrayRegion`, tetapi juga tidak mencapai tag `HGJNIRegionLRLog` atau `nativeInit returned` selama 15 detik. APK baseline kembali dipasang; data aplikasi tidak dihapus (`pm clear` tidak dijalankan). Jangan gunakan APK eksperimen sebagai build.
14. Trace statis `nativeInit` menunjukkan `jGetRenderer` mengembalikan `5`, lalu `InitializeApp` membuat `ResourceManager` dan menulis pointer ke `theResourceManager`. Jalur normal `CountryInformation::Initialize` kembali tanpa membersihkannya; hipotesis manager null menjadi kurang mungkin, tetapi pointer belum diperiksa langsung saat runtime.
15. Instrumentasi Java merekam `onSurfaceCreated`, `WrapperJinterface.initialize`, pemanggilan dan kembalinya `nativeInit`. Proses lalu crash saat `DrawLogo` memanggil `CSOGL_grpDrawImage` dengan handle gambar null. Ini memastikan crash terjadi pada render logo setelah inisialisasi native, bukan karena callback GL atau `nativeInit` tidak dijalankan.
16. Aset `Logo.png.jpg` di APK adalah PNG paletted 480×320. Menggantinya menjadi JPEG RGB 480×320 dengan nama yang sama tidak mengubah crash. Ketidakcocokan ekstensi `.jpg` dengan konten PNG bukan perbaikan yang cukup.
17. Perangkat Android 14 menolak pemasangan ulang package target 22 tanpa opsi ADB `--bypass-low-target-sdk-block`; opsi ini hanya melewati kebijakan pemasangan untuk pengujian lokal, bukan memperbaiki kompatibilitas runtime atau menaikkan target SDK.
18. Pada sesi 2026-12-17, ADB tersambung ke Infinix `X6833B`, Android 14/API 34; user aktif adalah 0. APK probe yang terpasang setelah eksperimen diverifikasi kembali byte-identik dengan baseline lokal (SHA-256 `5e2d80d8e580f83062411fbbdbba5d95e88c82bd6572fece7663734dd0ef17f4`). Paket legacy `com.com2us.HG` tidak disentuh dan tetap terpasang pada Guest user 10 yang berhenti.
19. Probe `GetIntArrayElements` setelah callback pada percobaan awal mencatat marker argumen, tetapi tidak mencatat nilai hasil refresh dan proses kemudian fault di `__utilCreateImage+54` (`libgame.so+0x65eb2`, fault `0x6`). Investigasi berikutnya menemukan bug pada wrapper diagnostik `patch_image_result_probe.py`: wrapper memuat argumen stack kelima ke `r0` tetapi tidak memulihkan pointer output asli sebelum memanggil `CreateImageEx`. Karena itu fault tersebut berasal dari wrapper eksperimen, bukan bukti bug game/backend. Lihat temuan 22 dan log hasil probe terkoreksi.

20. Probe pasca-callback yang memakai `GetIntArrayElements` (JNI slot 187), menyalin dua integer ke output native, lalu melepas view sementara dengan `ReleaseIntArrayElements(..., JNI_ABORT)` berhasil mendapatkan nilai yang sama dengan callback Java dan entri aset pada APK probe yang diuji: `Logo.png.jpg` offset `10,315,178`, length `133,357`; `UI_loading_eng.png.jpg` offset `1,737,589`, length `92,256`. Offset dapat bergeser pada APK dengan susunan/ukuran library berbeda; jangan hardcode nilai ini.
21. Dengan wrapper `patch_image_call_args_probe.py` yang mengembalikan argumen asli, dua panggilan `CreateImageEx` menerima pointer data dan size yang valid serta mengembalikan `1` dengan output pointer non-null. Ini membuktikan jalur baca resource dan pembuatan image awal berhasil pada build diagnostik tersebut; bukan bukti bahwa render/lifecycle atau gameplay berhasil.
22. Log `jni-elements-after-callback-values-run.log` mencatat cached `jint*` dan view baru yang berbeda alamatnya, sementara nilai view baru cocok dengan Java. Ini konsisten dengan JNI mengembalikan salinan/view berbeda dan memperkuat hipotesis stale buffer awal, tetapi tidak membuktikan detail implementasi ART secara umum.
23. Pada run terkoreksi yang sama, sekitar 1–2 detik setelah image dibuat, proses `SIGABRT` dengan `Scudo ERROR: invalid chunk state when deallocating ...`; backtrace menunjuk `TM_Run+118` (`libgame.so+0x6c113`), pada `free()` node timer setelah unlink dari list. Ini blocker runtime baru; penyebab node invalid belum diketahui.
24. Audit statis menunjukkan `TM_Set` mengalokasikan node sekitar `0x20` byte dan menautkannya ke list; `TM_Unset` menandai status node nol dan memanggil `jUnsetTimer`, sedangkan `TM_Run` menghapus node dari list lalu membebaskannya. `DrawLogo` setelah selesai memanggil `UnloadImage`, `CS_knlUnsetTimer`, lalu `StartApplication`. Urutan ini memberi titik investigasi untuk stale/double free atau race, tetapi belum membuktikan penyebabnya. Pointer cached/fresh JNI dan alamat node Scudo yang tercatat berada pada rentang berbeda; itu tidak cukup untuk menyatakan JNI tidak berkaitan.

## Patch eksperimental yang tidak berhasil

Patch berikut dibuat hanya untuk diagnosis di `.work/experimental-logo-skip/`:

- Menjadikan pemanggilan gambar logo no-op membuat proses maju, tetapi kemudian berakhir dengan Scudo `invalid chunk state` pada jalur `free()`.
- Melewati pemanggilan `free()` tersebut menjaga proses tetap hidup sementara, tetapi tangkapan layar tetap hitam.
- Wrapper diagnostik lama `patch_image_result_probe.py` menyebabkan fault `0x6` karena merusak argumen output `CreateImageEx`. Jangan menafsirkan fault lama tersebut sebagai bug game; wrapper terpisah `patch_image_call_args_probe.py` memperbaiki pelestarian argumen dan membuktikan image call sukses.

Tidak satu pun patch tersebut adalah perbaikan rilis. Melewati render atau `free()` dapat merusak alur inisialisasi dan tidak boleh dianggap sebagai kompatibilitas yang berhasil.

## Bug dan risiko yang masih terbuka

| ID | Tingkat | Temuan | Status |
|---|---|---|---|
| HG-ANDROID14-001 | Blocker | Game belum melewati startup secara stabil. Baseline gagal saat logo memakai handle null; probe resource terkoreksi berhasil membuat image, lalu abort di `TM_Run+118`. | Belum diperbaiki. Crash logo baseline dan abort timer pada probe terkoreksi adalah dua observasi runtime berbeda; belum diketahui apakah keduanya berbagi akar masalah. |
| HG-ANDROID14-002 | Blocker untuk `targetSdk >= 23` | Linker Android 14 menolak `libgame.so` yang memiliki `DT_TEXTREL`. | Belum diperbaiki; perlu perubahan native yang benar, bukan hanya mengganti target SDK. |
| HG-MEMORY-001 | Tinggi | Scudo menolak deallocation karena invalid chunk state. | Reproduksi terkini ada di `TM_Run+118` pada node timer. Double-free, stale pointer, korupsi heap, dan race masih kemungkinan; jangan menghapus `free()` sebagai workaround. |
| HG-RESOURCE-001 | Tertangani di probe, belum diintegrasikan sebagai build playable | Baseline memberikan ukuran 0 dan `CreateImageEx` gagal; probe baru meneruskan size benar dan backend mengembalikan `1`. | Jalur resource APK berhasil dalam build diagnostik pasca-callback. Pastikan perubahan minimal diintegrasikan dan diuji tanpa wrapper logger sebelum menyebutnya perbaikan final. Jalur file eksternal tetap masalah terpisah. |
| HG-RESOURCE-002 | Diagnosis kuat; perbaikan probe tervalidasi | Array offset/length awal tidak terlihat benar di native setelah callback Java. | Reacquire `GetIntArrayElements` setelah callback menghasilkan angka yang cocok dengan Java dan aset; cached/fresh pointer berbeda. Integrasi permanen, error handling, dan regresi masih perlu diuji. `GetIntArrayRegion` tidak dipakai karena probe sebelumnya crash di ART (`fault 0x18`). |
| HG-TIMER-001 | Blocker | `TM_Run+118` memanggil `free()` pada node timer dan Scudo melaporkan invalid chunk state setelah image dibuat. | Audit awal `TM_Set`/`TM_Unset`/`TM_Run` selesai; perlu instrumentasi kepemilikan node dan urutan callback/timer untuk menemukan akar masalah. Belum ada patch yang tervalidasi. |
| HG-RESOURCE-003 | Tinggi | Path eksternal biasa tidak mengisi field length yang dibaca `File::GetLength()`. | Terkonfirmasi secara statis dan runtime: `open()` berhasil untuk `Logo.png`, tetapi `File+0x110` tetap 0. Perlu jalur ukuran berbasis `GetSize()` atau pengisian metadata yang benar; belum dipatch. |
| HG-ABI-001 | Risiko kompatibilitas | APK hanya menyediakan native 32-bit ARM lama. | Perlu diuji terhadap kebijakan dan dukungan perangkat; belum terbukti sebagai penyebab crash saat ini. |

## Validasi yang dilakukan

- `apktool` berhasil membangun ulang DEX diagnostik.
- APK probe ditandatangani dan dipasang pada package terpisah `com.heavygunner.nativeprobe`, user 0; pembaruan target 22 memerlukan `--bypass-low-target-sdk-block` pada perangkat ini. APK `com.com2us.HG` tidak ditimpa atau dihapus.
- Probe terpisah memverifikasi path eksternal dan APK dibuka dengan descriptor valid; callback Java melaporkan offset dan length aset positif.
- Probe parser merekam input native `@0|0|...`, dan probe `File::GetLength` mengonfirmasi nilai runtime 0; probe `CreateImageEx` mencatat size 0 dan return `-6`.
- Instrumentasi Java memverifikasi `nativeInit` kembali, lalu crash logo tetap terjadi di `CSOGL_grpGetImageFrameBuffer` melalui `CSOGL_grpDrawImage`.
- Penggantian konten PNG menjadi JPEG tidak mengubah crash. Probe `GetIntArrayRegion` eksperimental crash di ART dan tidak dipakai sebagai bukti perbaikan.
- APK asli tetap tidak berubah (SHA-256 diverifikasi kembali). Perangkat uji terdeteksi sebagai Infinix `X6833B` dengan Android 14.
- SHA-256 APK asli diperiksa kembali dan tetap sama.
- Uji ADB 2026-12-17: pada Infinix `X6833B`, probe pasca-callback mencatat offset/length yang benar untuk logo dan loading; `CreateImageEx` keduanya mengembalikan `1` dengan output pointer valid. Run tersebut lalu abort Scudo di `TM_Run+118`. Wrapper yang lebih lama menyebabkan fault `0x6` dan tidak boleh dipakai sebagai bukti bug game. Setelah eksperimen, APK probe baseline dipulihkan ke package `com.heavygunner.nativeprobe` pada user 0 dan diverifikasi byte-identik dengan SHA-256 yang dicatat di bagian Artefak. Paket asli `com.com2us.HG` pada Guest user 10 tidak disentuh; data aplikasi tidak dihapus.

Keberhasilan build dan pemasangan hanya membuktikan bahwa paket dapat dibuat dan dipasang; itu **bukan** bukti bahwa game dapat berjalan.

## Langkah lanjutan yang disarankan

1. Mulai dari baseline probe yang sudah dipulihkan; verifikasi hash instalasi sebelum eksperimen baru. Jangan memasang eksperimen ke `com.com2us.HG`, jangan uninstall paket asli, dan jangan menjalankan `pm clear`.
2. Buat probe timer minimal yang mencatat alamat node pada alokasi di `TM_Set`, perubahan status/unset, unlink, dan deallocation di `TM_Run`; korelasikan identitas timer, callback Java, thread, serta urutan waktu. Periksa kemungkinan double-unset, callback terlambat, node dipakai ulang, dan race. Jangan menonaktifkan `free()` sebagai “fix”.
3. Setelah akar masalah timer diketahui, uji ulang tanpa logger tambahan. Pisahkan perubahan JNI pasca-callback yang sudah terbukti membaca nilai benar dari wrapper `CreateImageEx`, supaya stack/register tidak tercampur. Integrasikan perubahan JNI sekecil mungkin dan verifikasi kedua aset serta render logo/loading.
4. Tangani jalur file eksternal terpisah: isi metadata length dari ukuran file yang sah (misalnya jalur `fstat`) atau gunakan jalur aset APK; jangan mengandalkan `File+0x110` untuk path biasa yang tidak pernah mengisinya.
5. Setelah timer dan resource aman, uji alur startup, layar, navigasi, dan gameplay nyata. Tangani `DT_TEXTREL` secara terpisah sebelum menaikkan `targetSdk`; pemasangan dengan bypass target rendah hanya alat uji lokal.
6. Jika distribusi APK repack diperlukan, tanda tangani dengan kunci yang dikendalikan pemilik dan dokumentasikan bahwa signature berbeda dari rilis resmi. APK tersebut tidak dapat memperbarui instalasi bertanda tangan Com2uS tanpa uninstall terlebih dahulu.

## Roadmap dan estimasi kerja

Estimasi berikut adalah perkiraan **waktu kerja aktif**, bukan jaminan durasi kalender. Rentangnya lebar karena APK native 32-bit ARM tidak disertai source atau simbol debug lengkap, dan setiap patch harus diverifikasi di perangkat agar tidak menimbulkan crash atau kerusakan memori.

| Tahap | Perkiraan aktif | Status / keluaran yang diperlukan |
|---|---:|---|
| 1. Diagnosis/perbaikan lifecycle timer dan Scudo | 1–4+ hari | **Blocker aktif dan langkah berikutnya.** Cari pemilik node timer invalid pada jalur `TM_Set` → `TM_Unset` → `TM_Run`; jangan sekadar melewati `free()`. Rentang bisa membesar jika perlu rekonstruksi fungsi native. |
| 2. Integrasi perbaikan JNI offset/length | 0,5–2 hari | Diagnosis dan proof-of-concept pasca-callback berhasil: dua aset memberi nilai benar dan `CreateImageEx` sukses. Belum menjadi build bersih/playable; integrasikan tanpa logger lalu uji ulang. |
| 3. Perbaikan panjang file eksternal | 0,5–2 hari | Isu independen: `open()` berhasil, tetapi metadata panjang path biasa tidak diisi sehingga `File::GetLength()` bernilai `0`. |
| 4. Verifikasi pemuatan aset, decode, dan render | 1–3 hari | Buktikan logo/loading dirender dan resource lifecycle bersih, tanpa wrapper diagnostic yang mengubah state. |
| 5. Uji alur permainan di perangkat | 1–3 hari | Setelah startup stabil, verifikasi tampilan, navigasi, kontrol/gameplay, serta kestabilan sesi. |
| 6. Analisis/perbaikan `DT_TEXTREL` untuk target SDK modern | 2–5+ hari | Risiko tinggi dan durasi paling tidak pasti; native library harus diperbaiki lalu diuji di Android 14. Mengubah target SDK saja tidak cukup. |
| 7. Build final, tanda tangan, dan regresi | 0,5–1 hari | Tahap akhir; belum dimulai. Signature repack akan berbeda dari rilis resmi. |

Perkiraan keseluruhan masih sekitar **1–3+ minggu waktu kerja aktif**, bukan janji kalender. Penyelesaian probe resource mengurangi ketidakpastian JNI, tetapi menemukan blocker timer yang harus diselesaikan terlebih dahulu. Belum ada APK yang terbukti playable.

### Mengapa diagnosis JNI memakan waktu

Nilai offset dan panjang teramati positif di Java, sedangkan parser native baseline menerima `@0|0|...`. Disassembly memperlihatkan native mengambil buffer `GetIntArrayElements` sebelum callback lalu membaca buffer tersebut setelah Java mengisi array. Reacquire sesudah callback pada probe terbaru menghasilkan nilai yang sama dengan Java dan aset APK, serta `CreateImageEx` mengembalikan sukses. Perbedaan alamat cached/fresh mendukung penjelasan bahwa view awal tidak mencerminkan perubahan Java. Jadi pendekatan reacquire pasca-callback kini terbukti sebagai proof-of-concept; perbaikannya tetap belum terintegrasi sebagai build final.

Percobaan lama tetap penting sebagai batasan: `GetIntArrayRegion` crash di ART (`fault 0x18`), dan fault `0x6` pada percobaan backend ternyata akibat wrapper diagnostic yang mengubah argumen output. Dengan wrapper yang benar, image dibuat, tetapi crash Scudo berikutnya di `TM_Run+118` menggeser blocker utama ke lifecycle timer/memori. Tahap panjang file eksternal independen dan tidak menjelaskan crash timer.

## Handoff untuk agen berikutnya

- Baca dokumen ini sebelum menjalankan analisis atau mengubah APK; `docs/README.md` adalah indeks dan memuat prosedur uji aman.
- Prioritas saat ini: root-cause node timer di `TM_Run+118`; pembacaan resource JNI pasca-callback sudah terbukti pada probe, tetapi startup masih abort.
- Source patch diagnostik terbaru: `.work/native-resource-probe/patch_jni_array_elements_after_callback.py`, `.work/native-resource-probe/patch_image_call_args_probe.py`, dan builder `.work/native-resource-probe/build_jni_array_elements_after_callback_probe.py`. Probe APK/library yang dihasilkan bukan release. Logcat mentah dikecualikan dari Git; angka dan kesimpulan penting sudah dicatat di dokumen ini.
- Pertahankan batas keamanan eksperimen: hanya package `com.heavygunner.nativeprobe` pada user 0. Jangan sentuh/uninstall `com.com2us.HG` pada Guest user 10, jangan hapus data aplikasi, dan pulihkan baseline sesudah setiap crash.
- Jangan menganggap build, install, atau `CreateImageEx ret=1` sebagai bukti playable. Klaim playable memerlukan startup stabil dan uji interaksi game di perangkat.

## Batasan

Analisis ini menggunakan APK yang tersedia, hasil inspeksi statis, logcat, dan uji pada satu perangkat. Tidak tersedia source native atau simbol debug lengkap. Log mentah perangkat tidak disimpan di Git karena dapat memuat aktivitas aplikasi lain; karena itu dokumen ini mempertahankan nilai dan backtrace relevan. Temuan yang belum dikonfirmasi diberi label sebagai hipotesis; tidak ada klaim bahwa game telah berhasil diperbaiki.

# Heavy Gunner 3D — temuan reverse engineering

- Tanggal pemeriksaan: 2026-12-17
- Target uji: Infinix Note 30 (`X6833B`), Android 14 / API 34
- Paket: `com.com2us.HG`, versi `1.0.8` (`versionCode=9`)

## Ringkasan

APK asli dapat dipasang setelah dibuat ulang dengan `targetSdk=22`, tetapi game masih crash saat mulai di Android 14. Menaikkan `targetSdk` ke 23 atau lebih bukan solusi: Android linker menolak `libgame.so` karena `DT_TEXTREL`. Patch eksperimental yang melewati pemanggilan gambar logo juga belum menghasilkan game yang dapat dimainkan.

**Status:** belum ada build yang terbukti berfungsi. APK legacy `HeavyGunner3D-InfinixNote30-Android14-legacy.apk` tetap terpasang; APK diagnostik berada di package terpisah `com.heavygunner.nativeprobe`. Jangan gunakan APK probe atau patch eksperimental sebagai rilis.

## Artefak dan integritas

- APK sumber: `00734-HeavyGunner3D-v1.0.8.apk`
- SHA-256 APK sumber yang diverifikasi: `23cf7eff18c24f09947126d863fa5e27805787d32255d68f2909454461728873`
- APK legacy yang diuji: `HeavyGunner3D-InfinixNote30-Android14-legacy.apk`
- Repack hanya mengubah DEX atau manifest seperlunya; APK asli tetap tidak berubah.
- APK repack ditandatangani dengan kunci lokal. Tanda tangan tersebut **bukan** tanda tangan Com2uS.
- Kunci penandatanganan dan APK tidak disimpan di Git.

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

## Patch eksperimental yang tidak berhasil

Patch berikut dibuat hanya untuk diagnosis di `.work/experimental-logo-skip/`:

- Menjadikan pemanggilan gambar logo no-op membuat proses maju, tetapi kemudian berakhir dengan Scudo `invalid chunk state` pada jalur `free()`.
- Melewati pemanggilan `free()` tersebut menjaga proses tetap hidup sementara, tetapi tangkapan layar tetap hitam.

Keduanya bukan perbaikan. Melewati render atau pembebasan memori dapat merusak alur inisialisasi dan tidak boleh dianggap sebagai kompatibilitas yang berhasil.

## Bug dan risiko yang masih terbuka

| ID | Tingkat | Temuan | Status |
|---|---|---|---|
| HG-ANDROID14-001 | Blocker | Crash native saat startup ketika `DrawLogo` menggambar handle gambar null. | Belum diperbaiki; ukuran resource 0 menghasilkan handle gagal. Hipotesis utama tetap buffer `GetIntArrayElements` yang diperoleh sebelum callback; probe `GetIntArrayRegion` sendiri crash di ART, jadi jalur penggantinya belum tervalidasi. |
| HG-ANDROID14-002 | Blocker untuk `targetSdk >= 23` | Linker Android 14 menolak `libgame.so` yang memiliki `DT_TEXTREL`. | Belum diperbaiki; perlu perubahan native yang benar, bukan hanya mengganti target SDK. |
| HG-MEMORY-001 | Tinggi | Patch no-op logo diikuti abort Scudo `invalid chunk state` pada deallocation. | Akar masalah belum ditentukan; kemungkinan double-free, stale pointer, atau korupsi heap belum dibedakan. |
| HG-RESOURCE-001 | Blocker | Ukuran resource yang diteruskan ke `CreateImageEx` bernilai 0; backend mengembalikan `-6`, lalu `DrawLogo` merender handle null. | Terkonfirmasi pada runtime. `ResourceManager::Add` menulis `File::GetLength()` ke size output; getter membaca `File+0x110` yang bernilai 0. Callback Java aset APK melaporkan angka valid, tetapi path native menjadi `@0|0|...`. |
| HG-RESOURCE-002 | Blocker | Array offset/length dari callback Java tidak terlihat di native pada jalur Android 14. | Java menulis nilai positif, tetapi native membaca buffer `GetIntArrayElements` yang diperoleh sebelum callback. Salinan yang tidak tersinkron tetap hipotesis utama; probe `GetIntArrayRegion` terbaru crash di ART (`fault 0x18`), sehingga penyebab dan perbaikan belum diketahui. |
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
- Uji ADB sesi 2026-12-17: perangkat terlihat melalui USB. Probe RX-gap pertama mencatat argumen sebelum `GetIntArrayRegion`, lalu crash dalam ART; varian `LR`-save dan varian logger-only tidak mencapai log callback atau `nativeInit returned` dalam 15 detik. APK probe baseline dipasang ulang dan SHA-256 remote/local cocok. Data aplikasi tidak dihapus.

Keberhasilan build dan pemasangan hanya membuktikan bahwa paket dapat dibuat dan dipasang; itu **bukan** bukti bahwa game dapat berjalan.

## Langkah lanjutan yang disarankan

1. Pertahankan APK probe baseline pada user 0; jangan memasang eksperimen ke package legacy. Backtrace `GetIntArrayRegion` sudah tersedia tetapi hanya dua frame, jadi identifikasi fault ART dan validasi ABI/stack/handle masih diperlukan.
2. Buat probe JNI yang lebih kecil dan terkontrol untuk memvalidasi `JNIEnv*`, global `jintArray`, slot 203, stack argumen kelima, dan pelestarian `LR` sebelum mengganti pembacaan buffer. Setelah pemanggilan aman, verifikasi parser menerima `@offset|length|base.apk` dan `File::GetLength()` positif.
3. Tangani jalur file eksternal terpisah: isi metadata length dari `fstat`/ukuran valid atau gunakan path aset APK; jangan mengandalkan `File+0x110` untuk file biasa yang tidak pernah mengisinya.
4. Setelah resource valid, uji pembacaan/dekode dan handle gambar tanpa melewati lifecycle timer atau memory management. Tangani `DT_TEXTREL` secara terpisah sebelum menaikkan `targetSdk`; uji tampilan nyata, navigasi, dan kestabilan.
5. Jika distribusi APK repack diperlukan, tandatangani dengan kunci yang dikendalikan pemilik dan dokumentasikan bahwa signature berbeda dari rilis resmi. APK tersebut tidak dapat memperbarui instalasi bertanda tangan Com2uS tanpa uninstall terlebih dahulu.

## Roadmap dan estimasi kerja

Estimasi berikut adalah perkiraan **waktu kerja aktif**, bukan jaminan durasi kalender. Rentangnya lebar karena APK native 32-bit ARM tidak disertai source atau simbol debug lengkap, dan setiap patch harus diverifikasi di perangkat agar tidak menimbulkan crash atau kerusakan memori.

| Tahap | Perkiraan | Status / keluaran yang diperlukan |
|---|---:|---|
| 1. Diagnosis dan perbaikan bridge JNI offset/length | 1–3 hari | Masih blocker. ADB sudah tersambung; probe `GetIntArrayRegion` crash di ART, sementara varian `LR`-save dan logger-only tidak mencapai callback dalam 15 detik. Belum ada perbaikan runtime yang tervalidasi. |
| 2. Perbaikan panjang file eksternal | 0,5–2 hari | Belum dimulai. Masalah terpisah: `open()` berhasil, tetapi metadata panjang untuk path biasa tidak diisi sehingga `File::GetLength()` bernilai `0`. |
| 3. Verifikasi pemuatan aset, decode, dan render | 1–3 hari | Menunggu ukuran resource valid; perlu memverifikasi data, hasil decode, dan handle gambar tanpa melewati lifecycle game. |
| 4. Uji kompatibilitas dan alur permainan di perangkat | 1–3 hari | Belum dapat dinilai tuntas sebelum game melewati startup; cakupan minimal termasuk tampilan, navigasi, dan kestabilan. |
| 5. Analisis/perbaikan `DT_TEXTREL` untuk target SDK modern | 2–5+ hari | Risiko tinggi dan durasi paling tidak pasti; native library harus diperbaiki dengan benar lalu diuji pada Android 14. Mengubah target SDK saja tidak cukup. |
| 6. Build final, tanda tangan, dan regresi | 0,5–1 hari | Tahap akhir; belum dimulai. Signature repack akan berbeda dari rilis resmi. |

Perkiraan keseluruhan awal sekitar **1–3 minggu**, dengan kemungkinan lebih lama jika perbaikan native memerlukan rekonstruksi fungsi atau menimbulkan regresi. Progres saat ini masih di tahap 1; belum ada APK yang terbukti berfungsi.

### Mengapa diagnosis JNI memakan waktu

Nilai offset dan panjang teramati positif di Java, sedangkan parser native menerima `@0|0|...`. Disassembly memperlihatkan native mengambil buffer `GetIntArrayElements` sebelum memanggil Java, lalu membaca buffer itu setelah callback. JNI mengizinkan buffer berupa salinan; bila ART memilihnya, perubahan Java pada objek `int[]` tidak otomatis masuk ke salinan native. Ini cocok dengan gejala, tetapi belum membuktikan mode salinan terjadi. Uji perangkat kini bisa dilakukan: probe `GetIntArrayRegion` benar-benar masuk ke ART tetapi crash dengan fault `0x18`; varian `LR`-save dan logger-only belum mencapai callback dalam durasi pengamatan. Tombstone menunjukkan fault saat `Thread::SetState` memakai `this=0x18` dan state `0x65`; ini mengarah ke state/thread handoff ART yang rusak, tetapi belum membuktikan apakah sumbernya JNIEnv, ABI/stack, atau handle. Belum ada patch runtime yang layak disebut perbaikan.

Tahap 2 (panjang file eksternal) bukan penyebab penundaan JNI dan dapat ditangani terpisah setelahnya. Menyelesaikannya terlalu dini tidak akan memperbaiki jalur aset APK yang saat ini gagal di tahap JNI.

## Batasan

Analisis ini menggunakan APK yang tersedia, hasil inspeksi statis, logcat, dan uji pada satu perangkat. Tidak tersedia source native atau simbol debug lengkap. Temuan yang belum dikonfirmasi diberi label sebagai hipotesis; tidak ada klaim bahwa game telah berhasil diperbaiki.

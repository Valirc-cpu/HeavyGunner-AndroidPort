# Heavy Gunner 3D — temuan reverse engineering

- Tanggal pemeriksaan: 2026-12-09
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
7. Probe sementara pada `WrapperJinterface.GetFileDescriptor` lolos verifikasi class setelah perbaikan instrumentasi, tetapi tidak menghasilkan log `HGAssetProbe` sebelum crash. Dengan demikian belum ada bukti bahwa metode itu dipanggil pada jalur pemuatan logo; keberadaan aset di ZIP juga belum membuktikan native berhasil membukanya atau mendekodenya.
8. Trace statis mempersempit jalur aset: `LoadFile` memanggil `CS_knlGetResourceID`; fungsi itu mengembalikan `-1` jika global `theResourceManager` null, atau meneruskan permintaan ke `ResourceManager::Add`. `Add` mencoba cache lalu `File::Open`; `File::Open` menyelesaikan path melalui `File::GetFullPathName` sebelum mencoba `open()`.
9. `File::GetFullPathName` memiliki cabang yang memanggil `CS_fsGetFileDescriptor`/`jGetFileDescriptorEx`, tetapi percobaan runtime tidak merekam callback Java tersebut. Belum diketahui apakah lookup memilih cabang path lain atau callback JNI gagal/terlewati. Ini mempersempit pencarian, bukan membuktikan akar masalah.
10. Pada jalur statis `nativeInit`, `jGetRenderer` mengembalikan `5`, lalu nilai itu diteruskan ke `InitializeApp`. Jalur tersebut membuat `ResourceManager` dan menulis pointer ke `theResourceManager`; cabang normal `CountryInformation::Initialize` kembali tanpa membersihkan manager. Ini membuat hipotesis manager null kurang mungkin pada jalur startup normal, tetapi pointer belum diperiksa langsung saat runtime dan panggilan lain masih perlu dikesampingkan.
11. Instrumentasi Java pada APK diagnostik package terpisah merekam `onSurfaceCreated`, `WrapperJinterface.initialize`, pemanggilan `nativeInit`, dan kembalinya `nativeInit`. Sesudahnya proses crash dengan `SIGSEGV` di alamat nol; backtrace menunjukkan `CSOGL_grpGetImageFrameBuffer` dipanggil oleh `CSOGL_grpDrawImage`. Ini memastikan crash terjadi pada jalur render logo setelah inisialisasi native selesai, bukan karena callback GL atau `nativeInit` tidak dijalankan.
12. Aset `Logo.png.jpg` ternyata PNG paletted 480×320. Mengganti konten aset di APK diagnostik menjadi JPEG RGB 480×320 dengan nama yang sama tidak mengubah crash `CSOGL_grpGetImageFrameBuffer`. Jadi ketidakcocokan ekstensi `.jpg` dengan konten PNG saja bukan perbaikan yang cukup; masalah path, pembacaan, decode, atau handle masih terbuka.
13. Trampoline native sementara yang dimaksudkan mencatat pemanggilan `LoadFile` tidak menghasilkan log dan mengubah perilaku sehingga proses crash sebelum `nativeInit` kembali. Hasil tersebut tidak valid untuk menyimpulkan apakah `LoadFile` dicapai; library ber-trampoline harus dianggap probe rusak dan tidak digunakan.
14. Perangkat Android 14 menolak pemasangan ulang package target 22 tanpa opsi ADB `--bypass-low-target-sdk-block`; opsi ini hanya melewati kebijakan pemasangan untuk pengujian lokal, bukan memperbaiki kompatibilitas runtime atau menaikkan target SDK.

## Patch eksperimental yang tidak berhasil

Patch berikut dibuat hanya untuk diagnosis di `.work/experimental-logo-skip/`:

- Menjadikan pemanggilan gambar logo no-op membuat proses maju, tetapi kemudian berakhir dengan Scudo `invalid chunk state` pada jalur `free()`.
- Melewati pemanggilan `free()` tersebut menjaga proses tetap hidup sementara, tetapi tangkapan layar tetap hitam.

Keduanya bukan perbaikan. Melewati render atau pembebasan memori dapat merusak alur inisialisasi dan tidak boleh dianggap sebagai kompatibilitas yang berhasil.

## Bug dan risiko yang masih terbuka

| ID | Tingkat | Temuan | Status |
|---|---|---|---|
| HG-ANDROID14-001 | Blocker | Crash native saat startup ketika `DrawLogo` menggambar handle gambar null. | Belum diperbaiki; penyebab handle null belum diketahui. |
| HG-ANDROID14-002 | Blocker untuk `targetSdk >= 23` | Linker Android 14 menolak `libgame.so` yang memiliki `DT_TEXTREL`. | Belum diperbaiki; perlu perubahan native yang benar, bukan hanya mengganti target SDK. |
| HG-MEMORY-001 | Tinggi | Patch no-op logo diikuti abort Scudo `invalid chunk state` pada deallocation. | Akar masalah belum ditentukan; kemungkinan double-free, stale pointer, atau korupsi heap belum dibedakan. |
| HG-RESOURCE-001 | Tinggi | Handle gambar logo null pada jalur render; penyebabnya belum diketahui. | Crash setelah `nativeInit` kembali terkonfirmasi pada `CSOGL_grpGetImageFrameBuffer`. Mengganti PNG bernama `.jpg` menjadi JPEG tidak menyelesaikan crash. Jalur lookup/dekode, hasil `LoadFile`, dan pointer manager belum terukur; native trampoline saat ini tidak valid. |
| HG-ABI-001 | Risiko kompatibilitas | APK hanya menyediakan native 32-bit ARM lama. | Perlu diuji terhadap kebijakan dan dukungan perangkat; belum terbukti sebagai penyebab crash saat ini. |

## Validasi yang dilakukan

- `apktool` berhasil membangun ulang DEX diagnostik.
- APK probe ditandatangani dan berhasil dipasang berdampingan dengan APK legacy pada package terpisah melalui ADB. Untuk target 22, pemasangan ulang memerlukan `--bypass-low-target-sdk-block` pada perangkat ini.
- Instrumentasi Java berhasil memverifikasi permukaan GL dan `nativeInit`; dengan library asli proses kembali dari `nativeInit`, lalu crash di `CSOGL_grpGetImageFrameBuffer` saat `CSOGL_grpDrawImage`.
- Penggantian konten logo PNG menjadi JPEG di probe tidak mengubah crash. Probe native trampoline tidak valid karena mengubah jalannya startup dan tidak boleh dipakai sebagai bukti lookup aset.
- APK asli tetap tidak berubah (SHA-256 diverifikasi kembali). Perangkat uji terdeteksi sebagai Infinix `X6833B` dengan Android 14.
- SHA-256 APK asli diperiksa kembali dan tetap sama.

Keberhasilan build dan pemasangan hanya membuktikan bahwa paket dapat dibuat dan dipasang; itu **bukan** bukti bahwa game dapat berjalan.

## Langkah lanjutan yang disarankan

1. Buktikan saat runtime nilai `theResourceManager` dan hasil `CS_knlGetResourceID` ketika `startClet` memanggil `LoadImage`; jika manager aktif, rekam nama file, jalur path yang dipilih, dan hasil `File::Open`/dekode.
2. Verifikasi path aktual, format gambar, dan hasil dekode melalui jalur native yang benar. Jangan menyimpulkan masalahnya hanya dari nama file atau keberadaan aset di APK.
3. Perbaiki akar masalah atau sediakan aset pengganti yang cocok dengan format yang diharapkan, tanpa melewati lifecycle timer dan memory management.
4. Setelah perbaikan native terbukti, tangani `DT_TEXTREL` secara terpisah sebelum menaikkan `targetSdk`; uji startup, tampilan nyata (bukan layar hitam), navigasi, dan kestabilan proses pada perangkat.
5. Jika distribusi APK repack diperlukan, tandatangani dengan kunci yang dikendalikan pemilik dan dokumentasikan bahwa signature berbeda dari rilis resmi. APK tersebut tidak dapat memperbarui instalasi bertanda tangan Com2uS tanpa uninstall terlebih dahulu.

## Batasan

Analisis ini menggunakan APK yang tersedia, hasil inspeksi statis, logcat, dan uji pada satu perangkat. Tidak tersedia source native atau simbol debug lengkap. Temuan yang belum dikonfirmasi diberi label sebagai hipotesis; tidak ada klaim bahwa game telah berhasil diperbaiki.

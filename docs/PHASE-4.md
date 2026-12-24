# Phase 4 — Segala kondisi

Rujukan tabel: `docs/UPGRADE.md` bagian **UI di segala kondisi**.

Hasil verifikasi: `npm test` 45/45 lulus, `npx tsc --noEmit` 0 error, `npm run lint` 0 error, `npm run build` sukses. Bukti layar ada di `docs/screenshots/phase-4/` (28 tangkapan rutin) dan `docs/screenshots/phase-4/conditions/` (19 tangkapan kondisi).

## Tabel kondisi

| Kondisi | Perilaku | Status | Bukti / catatan |
| --- | --- | --- | --- |
| Pertama kali, belum ada kendaraan | Ilustrasi, satu kalimat manfaat, tombol Tambah kendaraan | Lulus | `EmptyState` di `app/page.tsx` (ikon `Bike`, deskripsi manfaat, tombol `NewVehicleDialog`) |
| Ada kendaraan, belum ada riwayat | Status "Belum diatur" + ajakan isi servis terakhir | Lulus | `getVehicleDetailWithRules` menandai komponen `unconfigured` saat belum ada log; label CTA "Isi servis terakhir". `conditions/belum-diatur-360-{light,dark}.png`, `conditions/dashboard-belum-diatur-360-light.png` |
| Memuat | Skeleton sesuai bentuk konten | Lulus | `app/loading.tsx`, `app/vehicles/[id]/loading.tsx`; uji navigasi tertunda menampilkan 12 skeleton lalu konten. `conditions/memuat-skeleton-360-light.png` |
| Gagal simpan | Isian tetap ada, pesan jelas, tombol Coba lagi | Lulus | `FormError` dipakai di form odometer, servis, BBM, komponen, keluhan, bengkel, spesifikasi. Diuji pada Update KM dengan request gagal: angka 500 tetap, pesan merah + "Coba lagi", retry berhasil. `conditions/gagal-simpan-360-light.png` |
| Offline | Data terakhir tampil, catatan baru masuk antrean "Belum tersinkron" | Lulus | `StatusBanners` + `lib/outbox.ts` (`motolog-outbox-v1`): odometer/servis/BBM masuk antrean, pill "N catatan belum tersinkron", toast "Belum tersinkron", replay otomatis saat online lalu toast "antrean berhasil tersinkron". Foto nota dilewati saat offline. `conditions/offline-antrean-360-light.png` |
| Versi baru aplikasi | Tawarkan muat ulang, tidak reload saat form terisi | Lulus | `ServiceWorkerRegister` mengirim `motolog:update-available`; `StatusBanners` menampilkan "Versi baru tersedia" + tombol "Muat ulang" manual, tanpa reload otomatis. `conditions/versi-baru-360-light.png` |
| Input tidak valid | Pesan di bawah kolom, sebutkan batasnya | Lulus | Pesan Zod menyebut batas (mis. "Interval km minimal 1", "Nama kendaraan maksimal 100 karakter", "Maksimal 100 karakter" untuk spesifikasi) dan tampil di bawah form lewat `FormError`. `conditions/input-tidak-valid-360-light.png` |
| Hapus data | Konfirmasi dan Urungkan | Lulus | `ConfirmDeleteButton` + toast aksi "Urungkan" (8 detik) dengan snapshot restore untuk servis, BBM, komponen, keluhan, bengkel. Diuji hapus + Urungkan pada catatan servis. Pengecualian: hapus kendaraan memakai konfirmasi ketik plat tanpa Urungkan. `conditions/hapus-konfirmasi-360-light.png`, `conditions/hapus-urungkan-360-light.png` |
| Foto besar atau gagal unggah | Kompres di perangkat; catatan tetap bisa disimpan tanpa foto | Lulus | `compressImage` (WebP, sisi maks 1600 px) dan nota opsional; saat offline penyimpanan tetap jalan tanpa foto. `conditions/nota-opsional-360-light.png` |
| Penyimpanan penuh | Beri tahu dan arahkan ke ekspor cadangan | Lulus | Cek `navigator.storage.estimate()` ≥ 90% dan event `motolog:storage-full` menampilkan banner + tautan unduh `/api/backup` (JSON, foto tidak disertakan). `conditions/penyimpanan-penuh-360-light.png` |
| Izin notifikasi ditolak | Banner dalam aplikasi tetap jalan, tanpa meminta berulang | Lulus | `NotificationToggle` mendeteksi `permission === 'denied'`, tombol nonaktif berlabel "Notifikasi diblokir — pengingat di aplikasi tetap aktif", tanpa `requestPermission` ulang. `conditions/notifikasi-ditolak-360-light.png` |
| Data banyak (500+ catatan) | Muat bertahap, filter per tahun dan jenis | Lulus | Diuji 520 catatan: awal 20 + "Muat 20 catatan lagi (500 tersisa)", filter tahun (2024) dan jenis (Part/Jasa) memakai `lib/history.ts`. `conditions/500-riwayat-filter-360-{light,dark}.png` |
| Nama atau angka panjang | Tidak memecah layout; format Rp dan km Indonesia | Lulus | Uji data ekstrem: nama 76 karakter, plat 20 karakter, odometer 1.234.567 km. `conditions/nama-panjang-320-{light,dark}.png` |
| Layar 320 px sampai desktop | 1 kolom di ponsel; terpusat dan 2 kolom di layar lebar | Lulus | Tangkapan 320/360/430 terang+gelap untuk 8 layar, plus 1280 untuk garasi/riwayat/kendaraan/pengaturan |
| Keyboard terbuka | Tombol Simpan terjangkau, keypad numerik | Lulus | `interactiveWidget: resizes-content`; uji BottomSheet pada viewport 360×400: tombol Simpan terlihat (bawah 387 px), input memakai `inputMode="numeric"/"decimal"`, dan area gulir sheet bisa digeser. `conditions/keyboard-simpan-terjangkau-360-light.png` |
| Font sistem diperbesar 200% | Tidak ada teks terpotong | Lulus | Audit 9 rute × 320/430/1280 pada `fontSize = 32px`: 0 overflow, 0 teks terpotong (setelah perbaikan `Button`, `Badge`, grid, dan `truncate`). `conditions/font-200-320-light.png` |
| Notch dan home indicator | Gunakan `safe-area-inset` | Lulus (kode) | `viewportFit: "cover"`, utility `.safe-top/.safe-bottom` di `app/globals.css`, banner & bottom sheet menghormati inset. Tidak ada notch asli di Playwright |
| Tema | Terang, gelap, ikut sistem | Lulus | Varian gelap mengikuti `prefers-color-scheme`; seluruh tangkapan layar diambil dalam mode terang dan gelap |

## Matriks layar × kondisi

Keterangan: ✓ = diuji langsung, ○ = ditangani lewat komponen bersama / kode.

| Layar | Kosong | Memuat | Gagal simpan | Offline | Validasi | Hapus+Urungkan | Data banyak | 320–1280 | Font 200% | Keyboard | Tema |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Garasi (`/`) | ✓ | ✓ | ○ | ✓ | ○ | – | ✓ | ✓ | ✓ | ○ | ✓ |
| Detail kendaraan | ✓ | ✓ | ✓ | ✓ | ○ | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| Riwayat | ✓ | ✓ | ○ | ✓ | ○ | ✓ | ✓ | ✓ | ✓ | ○ | ✓ |
| BBM | ○ | ✓ | ○ | ✓ | ○ | ✓ | ✓ | ✓ | ✓ | ○ | ✓ |
| Persiapan | ○ | ✓ | – | ○ | ○ | – | ✓ | ✓ | ✓ | – | ✓ |
| Analitik | ○ | ✓ | – | ○ | – | – | ✓ | ✓ | ✓ | – | ✓ |
| Spesifikasi | ✓ | ✓ | ○ | ○ | ○ | – | – | ✓ | ✓ | – | ✓ |
| Pengaturan | ○ | ✓ | – | – | – | ✓ | – | ✓ | ✓ | – | ✓ |

## Tangkapan layar

- `docs/screenshots/phase-4/<layar>-{320,360,430}-{light,dark}.png` untuk 8 layar.
- `docs/screenshots/phase-4/<layar>-1280-{light,dark}.png` untuk garasi, kendaraan, riwayat, pengaturan.
- `docs/screenshots/phase-4/conditions/` untuk 18 kondisi di atas.

## Yang belum selesai

- Hapus kendaraan belum punya Urungkan (sengaja: konfirmasi ketik plat, karena menghapus kendaraan ikut menghapus seluruh riwayat).
- Foto nota tidak ikut di antrean offline dan tidak ikut ekspor `/api/backup`; pembersihan file nota setelah hapus permanen (tanpa Urungkan) ditunda ke Phase 5.
- Keyboard dan notch hanya diverifikasi lewat viewport pendek + kode `safe-area`, bukan perangkat fisik.
- Kondisi "gagal unggah foto" belum diuji dengan server storage yang benar-benar gagal; baru diverifikasi secara kode.
- Layar Persiapan/Analitik/BBM/Spesifikasi hanya diuji 200% dan ukuran layar, belum tiap kondisi error karena formnya berada di layar lain.

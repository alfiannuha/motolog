# Phase 5 — Pelengkap

Rujukan: `docs/UPGRADE.md` bagian **Phase 5 - Pelengkap**, tabel fitur tambahan, dan kriteria selesai "Ekspor, hapus data, lalu impor mengembalikan seluruh catatan dan foto".

Hasil verifikasi: `npm test` 51/51 lulus, `npx tsc --noEmit` 0 error, `npm run lint` 0 error, `npm run build` sukses. Bukti layar ada di `docs/screenshots/phase-5/` (12 tangkapan rutin) dan `docs/screenshots/phase-5/conditions/` (4 tangkapan kondisi).

## Fitur

| Fitur | Hasil | Status | Bukti / catatan |
| --- | --- | --- | --- |
| F-04 Foto nota (dikompres) | Kompres di perangkat sebelum unggah, termasuk saat ganti foto | Lulus | `compressImage` (`lib/receipt.ts`, WebP sisi maks 1600 px, kualitas 0,8) dipakai form servis baru dan edit riwayat (`components/logs/service-history.tsx`). Jika kompresi gagal, file asli dipakai; jika unggah gagal, catatan tetap bisa disimpan tanpa foto. `conditions/receipt-note-form-360-light.png` |
| F-06 Ringkasan biaya + grafik bulanan | Kartu "Bulan ini" dan grafik tren 6 bulan | Lulus | `components/analytics/expense-analytics.tsx`: kartu "Bulan ini (<bulan>)" menampilkan total servis bulan berjalan, kartu Total Spend/Cost per KM/Rata-rata per bulan, grafik batang bulanan dengan batang aktif berwarna aksen. `analytics-360-{light,dark}.png`, `analytics-430-{light,dark}.png` |
| Dokumen kendaraan | 5 kartu: pajak tahunan STNK, ganti plat 5 tahunan, asuransi, uji emisi, SIM | Lulus | `components/vehicles/legal-panel.tsx` + `lib/documents.ts` + `actions/vehicles.ts` (`getVehicleDocuments`, `updateVehicleDocuments`). Tanggal disimpan per kendaraan sebagai JSON di bucket privat `documents` lewat `lib/document-storage.ts`; kolom lama `tax_due_date`/`plate_due_date` tetap disinkronkan. Navigasi "+" → "Tambah dokumen" menuju `/vehicles/[id]#dokumen`. Dialog 5 kolom tanggal: `conditions/dokumen-dialog-360-light.png`. `dokumen-360-{light,dark}.png`, `dokumen-430-{light,dark}.png` |
| Cadangan dan pulihkan | Ekspor/impor 10 tabel + foto nota + dokumen | Lulus | Format cadangan v2 (`lib/backup.ts`), kompatibel baca v1. `GET /api/backup` mengekspor semua tabel, foto di bucket `receipts` (base64), dan dokumen kendaraan. `POST /api/backup` memvalidasi file dulu (tabel/kolom whitelist, path foto tanpa traversal, mime `image/*`, UUID dokumen) sebelum menulis; data di-upsert per `id` sehingga tidak menghapus data lain. UI di Pengaturan: "Cadangan & pulihkan" dengan konfirmasi "Pulihkan cadangan?". `pengaturan-360-{light,dark}.png`, `pengaturan-430-{light,dark}.png`, `conditions/import-confirm-360-light.png`, `conditions/import-success-360-light.png` |

Tidak ada perubahan skema tabel. Migrasi `supabase/migrations/add_vehicle_documents_storage.sql` hanya membuat bucket Storage privat `documents` (aplikasi juga membuatnya otomatis saat pertama menulis bila belum ada).

## Uji pulihkan di data kosong

Diuji pada build produksi (`npx next start`) dengan kendaraan sementara terisolasi (bukan kendaraan asli pengguna) yang diisi ke 10 tabel, 1 foto nota di bucket `receipts`, dan 1 dokumen kendaraan di bucket `documents`:

1. Ekspor `GET /api/backup` menghasilkan cadangan v2 berisi 10 tabel, foto nota, dan dokumen.
2. Semua data sementara dihapus dan dipastikan tidak ada (baris kendaraan, servis, BBM, keluhan nol; file foto dan dokumen hilang).
3. Impor `POST /api/backup` berhasil: `{ rows: 30, photos: 1, documents: 1 }`.
4. Diverifikasi: ke-10 baris tabel kembali, `receipt_image_url` tetap sama, byte foto hasil restore identik dengan aslinya, dan kelima tanggal dokumen sama.
5. File rusak (`app` bukan MotoLog) ditolak `400` sebelum menyentuh database. Permintaan impor tanpa sesi juga ditolak.
6. Jumlah baris seluruh tabel sebelum dan sesudah uji sama (`baseline counts equal: true`); kendaraan asli tidak berubah.

Catatan status kode: impor tanpa sesi dengan body tidak valid mengembalikan `400` karena validasi berjalan sebelum cek sesi; body valid tanpa sesi ditolak oleh `requireUser()`.

## Tes

- `lib/documents.test.ts` (3 tes): dokumen kosong, tanggal tidak valid/mustahil dibuang, dokumen lama mewarisi pajak dan plat dari kendaraan.
- `lib/backup.test.ts` (3 tes): cadangan v1 tanpa foto/dokumen tetap terbaca, cadangan v2 membawa foto dan dokumen, cadangan rusak ditolak sebelum menyentuh database.
- Total `npm test`: 51/51 lulus.

## Tangkapan layar

- `docs/screenshots/phase-5/<layar>-{360,430}-{light,dark}.png` untuk layar analitik (`analytics`), dokumen (`dokumen`), dan pengaturan (`pengaturan`). Tangkapan viewport 360 px tersimpan selebar 345 px karena scrollbar.
- `docs/screenshots/phase-5/conditions/`: `receipt-note-form-360-light.png`, `dokumen-dialog-360-light.png`, `import-confirm-360-light.png`, `import-success-360-light.png`.
- Tangkapan kondisi impor memakai file cadangan v2 kosong yang valid (`{"app":"MotoLog","version":2,"data":{},"photos":{},"documents":{}}`) sehingga tidak menulis data apa pun ke database.

## Yang belum selesai

- Dokumen disimpan sebagai JSON per kendaraan di Storage (`shortcut:` di `lib/document-storage.ts`); pindahkan ke tabel `vehicle_documents` saat migrasi skema memungkinkan.
- Impor bersifat gabung/timpa per `id` dan tidak menghapus data yang tidak ada di file; belum ada tombol "kosongkan data lalu pulihkan". Konfirmasi menjelaskan perilaku ini.
- Seluruh foto ikut dalam satu file JSON (base64); kumpulan foto yang sangat besar bisa mendekati batas ukuran body saat impor dan berat di memori.
- Pengingat push belum memasukkan tanggal dokumen kendaraan (hanya kartu status di layar kendaraan).
- Foto nota tetap tidak masuk antrean offline; restore foto hanya lewat impor cadangan.
- Pemulihan diuji pada data sementara di lingkungan Supabase yang sama, bukan restore ke proyek Supabase kosong yang benar-benar baru.

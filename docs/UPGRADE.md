# MotoLog: Strategi Peningkatan UI/UX dan Fitur untuk AI Agent

Dec 23, 2026 · @Nuha

## Temuan dari aplikasi saat ini

Amankan akses data lebih dulu: [aplikasi yang online](https://motolog-sandy.vercel.app/) menampilkan daftar kendaraan beserta plat nomor tanpa login (dicek 23 Desember 2026, hanya teks halaman utama).

| Temuan | Tindakan | Urgensi |
| --- | --- | --- |
| Data kendaraan terbuka untuk siapa pun yang punya tautan | Tambah login; cek di server untuk semua halaman, API, dan aksi simpan | Segera, sebelum Fase 1 |
| Zoom dimatikan (`user-scalable=no`, `maximum-scale=1`) | Hapus kedua pengaturan itu | Fase 1 |
| Ada tombol SOS yang tidak tercantum di PRD | Pertahankan, tulis fungsinya di PRD, pastikan tidak menutupi tombol lain | Fase 3 |
| Daftar kendaraan sudah punya tombol Update KM | Pertahankan sebagai jalur cepat | Fase 3 |

Prompt untuk perbaikan pertama:

```text
Audit dulu siapa yang bisa membaca dan mengubah data tanpa login.
Lalu usulkan autentikasi satu pengguna yang cocok dengan stack ini,
termasuk pengecekan di server untuk setiap halaman, API, dan server
action. Jangan hapus data yang ada. Tunggu persetujuanku.
```

## Cara pakai dan aturan kerja AI Agent

Kerjakan satu fase per sesi, mulai dari audit, dan jangan bangun ulang yang sudah berjalan. Ekspor dokumen ini ke Markdown, simpan di repo sebagai `docs/UPGRADE.md`, bersama PRD.

Prompt pembuka:

```text
Baca docs/PRD.md dan docs/UPGRADE.md sampai selesai.
Kerjakan HANYA Fase 0: audit kode yang ada. Jangan ubah kode.
Laporkan: stack, struktur folder, model data, status F-01 s.d. F-06,
masalah UI/UX, dan rencana Fase 1. Tunggu persetujuanku.
```

Aturan untuk Agent:

1. Pakai stack dan pola yang sudah ada. Usulkan dulu sebelum menambah library besar.
2. Jangan hapus atau ubah data pengguna. Perubahan skema wajib punya migrasi dan cadangan.
3. Prioritas: PRD (P0, lalu P1), baru fitur tambahan di dokumen ini.
4. Referensi RideCheck hanya untuk pola UX. Jangan tiru logo, ikon, ilustrasi, teks, atau model 3D-nya.
5. Setiap layar wajib memenuhi tabel “UI di segala kondisi”.
6. Akhiri tiap fase dengan hasil tes, screenshot 360 px dan 430 px (terang dan gelap), serta daftar yang belum selesai.

## Analisis referensi dan batasan PWA

Ambil pola perawatan dari RideCheck, dan tinggalkan fitur yang bergantung pada kemampuan aplikasi native.

| Pola di referensi | Keputusan | Penerapan di MotoLog |
| --- | --- | --- |
| Motor sebagai pusat layar, odometer besar | Ambil | Kartu kendaraan + odometer yang bisa diketuk untuk update |
| Grid komponen dengan label “Paling Penting” | Ambil | Grid status, komponen kritis di urutan atas |
| Perawatan kustom dengan interval km dan bulan | Ambil | Berlaku untuk semua komponen, bisa diubah |
| Tab Dokumen (STNK, SIM, asuransi, emisi) | Ambil | Pengingat berbasis tanggal |
| Ganti kendaraan dari header | Ambil | Pemilih kendaraan di semua layar utama |
| Kartu bagikan | Adaptasi | Ringkasan buku servis untuk calon pembeli |
| Bengkel terdekat dengan rating | Adaptasi | Daftar “Bengkel Saya” + tautan ke Maps |
| Model 3D | Adaptasi | Ilustrasi SVG ringan dengan pilihan warna |
| Onboarding 6 slide | Adaptasi | Langsung isi data kendaraan, maksimal 3 langkah |
| Lacak perjalanan otomatis, info di lock screen | Tunda | Tidak realistis untuk PWA |
| Paywall, stiker, keausan per perjalanan | Lewati | Di luar tujuan PRD |

Batasan yang harus diketahui Agent:

- Jangan menjanjikan pelacakan GPS di latar belakang. Aplikasi web [berhenti menerima lokasi saat tidak di depan layar](https://lists.w3.org/Archives/Public/public-device-apis-log/2021Apr/0043.html).
- Di iPhone, Web Push butuh iOS 16.4+, aplikasi terpasang di Home Screen, dan izin diminta lewat ketukan pengguna ([WebKit](https://webkit.org/?p=13878)).
- Background Sync [belum didukung di iOS](https://firt.dev/notes/pwa-ios/). Sinkronkan antrean offline saat aplikasi dibuka atau kembali online.

## Arah desain dan navigasi

Pengguna harus tahu dalam 3 detik apa yang perlu diservis, lalu mencatatnya dalam kurang dari 15 detik.

### Navigasi bawah

| Tab | Isi |
| --- | --- |
| Garasi | Kendaraan aktif, odometer, 3 item paling mendesak, grid komponen |
| Riwayat | Lini masa servis, filter jenis, foto nota |
| Tombol + (tengah) | Update km, Catat servis, Tambah dokumen |
| Biaya | Total bulan ini, tren, biaya per km |
| Lainnya | Dokumen, Bengkel Saya, pengaturan, ekspor dan cadangan |

### Alur cepat

- **Update km:** tombol + → keypad angka, terisi angka terakhir → Simpan.
- **Catat servis:** pilih komponen (bisa banyak sekaligus) → biaya dan bengkel → Simpan. Tanggal dan km terisi otomatis.
- **Dari kartu komponen:** ketuk “Sudah diganti” untuk membuka form yang sudah terisi.

### Token desain

| Token | Gelap | Terang |
| --- | --- | --- |
| Latar | #0B0C0F | #F6F7F9 |
| Kartu | #17191E | #FFFFFF |
| Teks utama | #F3F4F6 | #111318 |
| Teks sekunder | #A1A7B3 | #565D6B |
| Aksen | #FF8A3D | #B45309 |
| Aman | #34D399 | #047857 |
| Segera | #FBBF24 | #92610A |
| Overdue | #F87171 | #B91C1C |

- Status selalu memakai warna, ikon, dan teks, misalnya “Segera · 400 km lagi”.
- Teks isi minimal 16 px, angka odometer 40 px dengan digit tabular.
- Area sentuh minimal 48 px, jarak kelipatan 4 px, radius kartu 16 px.
- Teks di atas tombol aksen: gelap pada tema gelap, putih pada tema terang.
- Animasi 150–250 ms dan hormati `prefers-reduced-motion`.

## Fitur dan aturan logika

Nilai tambah terbesar adalah perkiraan tanggal servis yang akurat tanpa GPS.

| Fitur tambahan | Isi | Prioritas |
| --- | --- | --- |
| Perkiraan jatuh tempo | “Oli mesin kira-kira 14 hari lagi” dari rata-rata km harian | Tinggi |
| Preset komponen | Matic, bebek, sport, mobil; hanya komponen yang relevan | Tinggi |
| Cadangan dan pulihkan | Ekspor dan impor semua data, termasuk foto | Tinggi |
| Dokumen kendaraan | Pajak tahunan STNK, ganti plat 5 tahunan, asuransi, emisi, SIM | Sedang |
| Biaya per km | Total biaya dibagi jarak tercatat | Sedang |
| Bengkel Saya | Nama, kontak, lokasi, riwayat biaya | Rendah |

### Status komponen (F-05)

- Sisa km = km servis terakhir + interval km − km sekarang.
- Sisa hari = (tanggal servis terakhir + interval bulan) − hari ini.
- **Overdue:** salah satu sisa ≤ 0.
- **Segera:** sisa ≤ 500 km atau ≤ 14 hari.
- **Aman:** selain dua kondisi di atas.
- **Belum diatur:** belum ada riwayat atau interval; tampil abu-abu, bukan hijau.

Interval preset hanyalah saran yang bisa diubah. Agent tidak boleh mengarang angka pabrikan; minta pengguna mencocokkannya dengan buku servis.

### Perkiraan dan validasi odometer

- Hitung rata-rata harian dari catatan 90 hari terakhir. Perlu minimal 2 catatan berjarak 7 hari; jika kurang, jangan tampilkan perkiraan.
- Catatan bertanggal mundur harus berada di antara km catatan sebelum dan sesudahnya.
- Sediakan “Koreksi odometer” untuk salah ketik atau ganti speedometer, dengan alasan tercatat.
- Lonjakan tidak wajar (misalnya > 1.000 km sehari) minta konfirmasi, jangan ditolak.

### Pengingat

PRD meminta pengingat proaktif di tujuan MVP, tetapi F-07 ada di Phase 2. Untuk MVP, tampilkan banner dan badge di dalam aplikasi serta ekspor ke kalender (.ics). Push atau Telegram menyusul karena butuh server.

## UI di segala kondisi

Setiap layar dianggap belum selesai sampai semua baris yang relevan di bawah ini ditangani.

| Kondisi | Perilaku yang diharapkan |
| --- | --- |
| Pertama kali, belum ada kendaraan | Ilustrasi, satu kalimat manfaat, tombol “Tambah kendaraan” |
| Ada kendaraan, belum ada riwayat | Status “Belum diatur” + ajakan isi servis terakhir, boleh perkiraan |
| Memuat | Skeleton sesuai bentuk konten, tanpa layar putih |
| Gagal simpan | Isian tetap ada, pesan jelas, tombol Coba lagi |
| Offline | Data terakhir tampil, catatan baru masuk antrean berlabel “Belum tersinkron” |
| Versi baru aplikasi | Tawarkan muat ulang; jangan reload saat form terisi |
| Input tidak valid | Pesan di bawah kolom, sebutkan batasnya |
| Hapus data | Konfirmasi dan Urungkan |
| Foto besar atau gagal unggah | Kompres di perangkat; catatan tetap bisa disimpan tanpa foto |
| Penyimpanan penuh | Beri tahu dan arahkan ke ekspor cadangan |
| Izin notifikasi ditolak | Banner dalam aplikasi tetap jalan, tanpa meminta berulang |
| Data banyak (500+ catatan) | Muat bertahap, filter per tahun dan jenis |
| Nama atau angka panjang | Tidak memecah layout; format Rp dan km Indonesia |
| Layar 320 px sampai desktop | 1 kolom di ponsel; konten terpusat dan 2 kolom di layar lebar |
| Keyboard terbuka | Tombol Simpan tetap terjangkau, keypad numerik untuk angka |
| Font sistem diperbesar 200% | Tidak ada teks terpotong |
| Notch dan home indicator | Gunakan `safe-area-inset` |
| Tema | Terang, gelap, ikut sistem |

## Tahapan kerja dan prompt per fase

Fondasi dan logika didahulukan, supaya tampilan baru tidak dibangun di atas data yang salah.

| Fase | Hasil | Lulus jika |
| --- | --- | --- |
| 0. Audit | Laporan kondisi kode dan rencana | Kamu setuju dengan rencananya |
| 1. Fondasi | Token, tema, komponen dasar, navigasi | Layar lama berjalan di komponen baru |
| 2. Logika | Status, validasi odometer, preset | Unit test kasus batas lolos |
| 3. Layar inti | Garasi, update km, catat servis, riwayat | Alur catat < 15 detik |
| 4. Segala kondisi | Empty, error, offline, responsif | Tabel kondisi terpenuhi |
| 5. Pelengkap | Nota, biaya, dokumen, cadangan | F-04 dan F-06 selesai, pulihkan data berhasil |
| 6. Poles | Animasi, ilustrasi, performa, aksesibilitas | Kriteria selesai terpenuhi |

Prompt siap tempel:

```text
FASE 1 - Fondasi
Buat design token terang/gelap sesuai UPGRADE.md, lalu komponen:
Button, Card, StatusBadge, ProgressBar, BottomSheet, Input angka,
EmptyState, Skeleton, Toast, navigasi bawah. Pindahkan layar lama
ke komponen ini tanpa mengubah perilakunya.
```

```text
FASE 2 - Logika
Buat fungsi murni untuk status komponen, perkiraan jatuh tempo, dan
validasi odometer. Tulis unit test dulu: tepat 500 km, tepat 14 hari,
sisa 0, tanpa riwayat, tanggal mundur, koreksi odometer, akhir bulan.
```

```text
FASE 3 - Layar inti
Bangun Garasi, Update km, Catat servis (multi-komponen), dan Riwayat.
Garasi menampilkan item paling mendesak di atas. Ukur jumlah ketukan
dan waktu tiap alur, lalu laporkan.
```

```text
FASE 4 - Segala kondisi
Uji setiap layar terhadap tabel "UI di segala kondisi". Buat daftar
layar x kondisi (lulus/gagal), perbaiki yang gagal, lampirkan screenshot.
```

```text
FASE 5 - Pelengkap
Tambahkan foto nota (dikompres), ringkasan biaya + grafik bulanan,
dokumen kendaraan, ekspor/impor cadangan. Uji pulihkan di data kosong.
```

```text
FASE 6 - Poles
Tambahkan animasi ringan dan ilustrasi SVG orisinal. Jalankan Lighthouse
di mode mobile, perbaiki performa dan aksesibilitas, laporkan sebelum/sesudah.
```

## Kriteria selesai

Rilis dianggap siap jika semua butir ini lolos di perangkat asli, Android dan iPhone.

- [ ] Update km dan catat servis masing-masing selesai < 15 detik
- [ ] First Contentful Paint < 1,2 detik pada jaringan seluler
- [ ] Bisa dipasang ke Home Screen dan membuka data terakhir saat offline
- [ ] Odometer tidak valid tertolak, termasuk pada catatan bertanggal mundur
- [ ] Kontras teks minimal 4,5:1 di tema terang dan gelap
- [ ] Semua aksi punya label untuk pembaca layar
- [ ] Ekspor, hapus data, lalu impor mengembalikan seluruh catatan dan foto
- [ ] Tidak ada scroll horizontal pada lebar 320 px

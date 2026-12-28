# MotoLog: Strategi Peningkatan UI/UX dan Fitur untuk AI Agent

Dec 23, 2026 · @Nuha

## Temuan dari aplikasi saat ini

Halaman utama kini sudah meminta login (dicek 24 Desember 2026). Pastikan API dan aksi simpan juga dicek di server. Sebelumnya, [aplikasi yang online](https://motolog-sandy.vercel.app/) menampilkan daftar kendaraan beserta plat nomor tanpa login (23 Desember 2026).

| Temuan | Tindakan | Urgensi |
| --- | --- | --- |
| Halaman utama sudah terkunci; API belum diperiksa | Cek sesi di server untuk semua halaman, API, dan aksi simpan | Segera, sebelum Fase 1 |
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
4. Ikuti tata letak, hierarki, dan gaya visual screenshot di docs/referensi/. Jangan salin logo, nama, ilustrasi, atau model 3D RideCheck.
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
| Lacak perjalanan, info di lock screen | Bertahap | Rekam manual di PWA; otomatis dan lock screen butuh aplikasi native |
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
| Kendaraan | Odometer, ilustrasi, segmen Komponen / Perawatan / Dokumen |
| Perjalanan | Tombol Mulai, daftar trip dengan peta rute |
| Riwayat | Servis dan biaya |
| Bengkel | Bengkel Saya |
| Tombol bulat terpisah (+) | Update km, Catat servis, Tambah dokumen |

### Alur cepat

- **Update km:** tombol + → keypad angka, terisi angka terakhir → Simpan.
- **Catat servis:** pilih komponen (bisa banyak sekaligus) → biaya dan bengkel → Simpan. Tanggal dan km terisi otomatis.
- **Dari kartu komponen:** ketuk “Sudah diganti” untuk membuka form yang sudah terisi.

### Token desain

| Token | Gelap | Terang |
| --- | --- | --- |
| Latar | #08090B | #F2F2F7 |
| Kartu | #1C1C1E | #FFFFFF |
| Teks utama | #FFFFFF | #111114 |
| Teks sekunder | #98989F | #5C5C62 |
| Aksen (ikon, tautan) | #0A84FF | #0066D6 |
| Tombol terisi | #0071E3 | #0066D6 |
| Aman | #30D158 | #047857 |
| Segera | #FFB340 | #92610A |
| Overdue | #FF6961 | #B91C1C |

- Status selalu memakai warna, ikon, dan teks, misalnya “Segera · 400 km lagi”.
- Teks isi minimal 16 px, angka odometer 40 px dengan digit tabular.
- Area sentuh minimal 48 px, jarak kelipatan 4 px, radius kartu 20 px, tombol berbentuk pil.
- Teks di atas tombol terisi selalu putih dan tebal.
- Animasi 150–250 ms dan hormati `prefers-reduced-motion`.

## Spesifikasi layar sesuai referensi

Agent harus melihat gambarnya langsung: simpan screenshot referensi di `docs/referensi/` dan cocokkan tiap layar berdampingan.

| Layar | Susunan dari atas ke bawah |
| --- | --- |
| Kendaraan | Header (pengaturan bulat, nama kendaraan + panah di tengah, bagikan bulat); chip status; kotak odometer besar; ilustrasi motor; kartu ringkasan; segmen Komponen / Perawatan / Dokumen |
| Grid komponen | 2 kolom, kartu sama tinggi: bintang dan info di sudut, nama di tengah, ikon besar, badge “Paling Penting”, status atau “Ketuk untuk atur” |
| Detail trip | Peta penuh + panel bawah: nama kendaraan, tanggal, chip jarak, durasi, kecepatan |
| Daftar trip | Judul “Bulan Ini”; kartu berisi peta rute, nama, tanggal, jarak, tombol bagikan |
| Form tambah | Tombol kembali bulat, ikon besar di tengah, satu kartu berisi baris label kiri dan input kanan, tombol Simpan pil |
| Semua layar | Navigasi bawah mengambang berbentuk pil + tombol bulat terpisah |

```text
PERBAIKAN UI
Buka semua gambar di docs/referensi/. Untuk tiap layar, buat screenshot
aplikasi di lebar 390 px, bandingkan berdampingan, tulis daftar bedanya
(jarak, ukuran huruf, radius, warna, ikon, perataan), lalu perbaiki.
Ulangi sampai daftar kosong. Kerjakan satu layar dulu (Kendaraan) dan
tunggu persetujuanku. Pakai satu set ikon dan komponen bersama.
```

## Perjalanan dan berbagi

Trip log, stiker statistik, dan bagikan rute bisa dibuat di web; pencatatan km yang benar-benar otomatis butuh aplikasi native.

| Tahap | Cara kerja | Batasan |
| --- | --- | --- |
| A. PWA (kerjakan dulu) | Ketuk Mulai, GPS merekam, ketuk Selesai | Aplikasi harus tetap terbuka dan layar menyala |
| B. Aplikasi native dengan Capacitor | Lokasi direkam [di latar belakang](https://github.com/capacitor-community/background-geolocation) | Perlu build Android/iOS; untuk iPhone perlu Mac dan akun Apple Developer |

- **Layar menyala:** pakai Screen Wake Lock. Di aplikasi Home Screen iPhone baru berfungsi [sejak iOS 18.4](https://developer.apple.com/documentation/safari-release-notes/safari-18_4-release-notes.md).
- **Data trip:** kendaraan, waktu mulai dan selesai, jarak, durasi, kecepatan rata-rata dan tertinggi, titik rute.
- **Saring GPS:** buang titik dengan akurasi > 30 m dan lompatan tidak wajar; tandai celah jika rekaman terputus.
- **Odometer:** jarak trip menambah angka *perkiraan*. Saat pengguna mengisi angka speedometer, angka itu yang dipakai.
- **Pamer Stat:** gambar 1080 × 1920 dengan tiga varian: foto latar, kartu saja, stiker transparan.
- **Bagikan Rute:** garis rute + statistik, dibagikan lewat Web Share, dengan unduh sebagai cadangan.
- **Privasi:** secara bawaan sembunyikan 200 m awal dan akhir rute agar lokasi rumah tidak terbaca.

```text
FITUR TRIP (Tahap A)
Buat model Trip dengan migrasi, layar Mulai/Selesai, daftar dan detail
trip dengan peta, lalu Pamer Stat dan Bagikan Rute sesuai UPGRADE.md.
Data lokasi hanya boleh dibaca pemiliknya. Tulis unit test untuk hitung
jarak dan saringan GPS. Uji di ponsel asli sambil berkendara sebagai
penumpang atau berjalan kaki. Jangan mulai Tahap B tanpa persetujuanku.
```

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

PRD meminta pengingat proaktif di tujuan MVP, tetapi F-07 ada di Phase 2. Untuk MVP, tampilkan banner dan badge di dalam aplikasi, ditambah Web Push memakai package yang sudah ada di proyek; ekspor ke kalender (.ics) dan Telegram menyusul.

```text
WEB PUSH
Periksa dulu package web push yang sudah ada dan apa yang sudah
terhubung: service worker, kunci VAPID, penyimpanan subscription.
Pakai package itu, jangan tambah yang baru. Lengkapi: tombol
"Aktifkan pengingat" (izin hanya diminta saat diketuk), pengecekan
terjadwal harian di server, satu notifikasi per item per status
(Segera, Overdue), dan hapus subscription yang sudah tidak valid.
Uji di Android dan iPhone yang sudah dipasang ke Home Screen.
```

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

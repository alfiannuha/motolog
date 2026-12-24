# Phase 6 — Poles

Rujukan: `docs/UPGRADE.md` bagian **FASE 6 - Poles** dan **Kriteria selesai**.

Hasil verifikasi akhir: `npm test` 51/51 lulus, `npx tsc --noEmit` 0 error, `npm run lint` 0 error, `npm run build` sukses. Lighthouse 13.9.1 mode mobile (default emulation, Chrome headless, build produksi `next start`) dijalankan pada `/login` dan `/` terautentikasi. Bukti layar ada di `docs/screenshots/phase-6/` (16 tangkapan rutin) dan `docs/screenshots/phase-6/conditions/` (4 tangkapan kondisi).

## Animasi ringan

- Kelas utilitas di `app/globals.css`: `.motion-rise` (200 ms), `.motion-fade` (180 ms), `.motion-slide-up` (200 ms), semuanya `ease-out` dan hanya `transform`/`opacity`.
- Dipakai pada kartu (`Card`), kartu status komponen, ringkasan kesehatan, dokumen, analitik BBM, banner status, toast, empty state, halaman error/tidak ditemukan, dan banner instalasi PWA.
- Grafik tren biaya memakai transisi tinggi batang 200 ms (`transition-[height] duration-200`).
- Aturan `@media (prefers-reduced-motion: reduce)` yang sudah ada di `app/globals.css` memaksa durasi animasi/transisi menjadi `0.01ms`; diverifikasi lewat Playwright: durasi `.motion-rise` `0.2s` normal dan `1e-05s` saat `reducedMotion: 'reduce'`.

## Ilustrasi SVG orisinal

Komponen baru `components/illustrations/moto-illustrations.tsx` (inline SVG, `aria-hidden`, memakai token tema sehingga mengikuti terang/gelap):

- `GarageIllustration` — garasi kosong, dipakai di empty state "Belum ada kendaraan" (`app/page.tsx`).
- `EmptyRoadIllustration` — jalan kosong, dipakai di empty state riwayat servis kosong (`components/logs/service-history.tsx`).
- `NotFoundIllustration` — halaman tidak ditemukan (`app/not-found.tsx`).

`EmptyState` sekarang menerima prop `illustration` selain `icon`, dan empty state BBM memakai `EmptyState` yang sama. Ilustrasi dibuat manual dari bentuk dasar, bukan meniru aset referensi.

## Performa dan aksesibilitas

### Perbaikan yang dilakukan

- **Banner instalasi PWA tidak lagi menjadi LCP.** `components/pwa/install-prompt.tsx` menunda tampilan sampai interaksi pengguna pertama (`pointerdown`/`keydown`/`scroll`/`touchstart`). Sebelumnya banner "Akses lebih cepat dari layar utama HP-mu." muncul belakangan dan menjadi elemen LCP 3,2 s.
- **`robots.txt`** ditambahkan lewat `app/robots.ts` dan dikecualikan dari redirect login di `proxy.ts`.
- **Label pembaca layar:** `aria-label` tombol update odometer kini menyertakan teks terlihat (`Update kilometer <nama>, sekarang <km>`), dan label FAB SOS menyertakan teks `SOS` (`SOS — buka toolkit darurat`) — menghilangkan kegagalan `label-content-name-mismatch`. Bintang rating bengkel diberi `role="img"` untuk menghilangkan `aria-prohibited-attr`. Tombol tutup dialog/sheet memakai label "Tutup".
- **Kontras:** latar status/banner `bg-safe/15`, `bg-due/15` diturunkan menjadi `/10` (status badge & banner di atas kartu: terang 4,78/4,66, gelap 7,60/8,57; overdue 5,45 terang / 5,53 gelap; amber `/10` di `fuel-panel` dan `pre-service-brief` ikut diseragamkan). Toast error memakai `text-background` alih-alih `text-white` pada latar overdue (gelap 7,07:1, sebelumnya 2,77:1; terang 6,04:1).
- **Area sentuh ≥ 48 px** pada aksi yang terlihat: tautan Kembali di 7 halaman kendaraan, tombol notifikasi (sekarang minimal 48×48), Vehicle Passport, Kelola Komponen, Atur dokumen, Catat Isi BBM, Salin Brief, Print/Simpan PDF, Catat Keluhan, Isi Spesifikasi, Tambah/Edit bengkel, tautan Maps/telepon, tombol edit/hapus baris, dan tombol tutup dialog/sheet. Audit Playwright pada 8 layar utama (360 px) menemukan 0 aksi terlihat di bawah 48 px.

### Lighthouse mobile — sebelum vs sesudah

Mode mobile Lighthouse (bawaan), build produksi, `/` memakai sesi cookie sementara yang dibuat lokal untuk pengujian (data kendaraan asli tidak diubah).

| Halaman | Skor | Sebelum | Sesudah |
| --- | --- | --- | --- |
| `/` (terautentikasi) | Performance | 85 | **96** |
| | Accessibility | 100 | 100 |
| | Best Practices | 100 | 100 |
| | SEO | 91 | **100** |
| | FCP | 0,9 s | 0,9 s |
| | LCP | 3,2 s | **0,9 s** |
| | TBT | 230 ms | 190 ms |
| | CLS | 0,006 | 0,003 |
| | Speed Index | 5,0 s | 3,2 s |
| | TTFB | 830 ms | 440 ms |
| `/login` | Performance | 73 (73–96 antar-run) | **100** |
| | Accessibility | 100 | 100 |
| | Best Practices | 100 | 100 |
| | SEO | 91 | **100** |
| | FCP | 0,8 s | 0,9 s |
| | LCP | 0,8 s (run ulang 2,7 s) | 0,9 s |
| | TBT | 1.710 ms (run ulang 100 ms) | 70 ms |
| | CLS | 0 | 0 |
| | Speed Index | 2,0 s (run ulang 0,8 s) | 0,9 s |
| | TTFB | 30 ms | 30 ms |

Catatan: baseline `/login` sempat bervariasi antar-run (perf 73 lalu 96); setelah perbaikan hasilnya 100 pada kedua halaman. Kegagalan yang hilang di `/`: `label-content-name-mismatch`, `robots-txt`, dan LCP (sebelumnya elemen LCP adalah `<p>` banner PWA dengan `elementRenderDelay` ±2.957 ms). Sisa temuan informatif/oportunitas: `unused-javascript` (~50% hemat), `legacy-javascript-insight`, `render-blocking-insight`, `network-dependency-tree-insight`, `bf-cache`; bukan kegagalan aksesibilitas atau kriteria selesai.

Audit aksesibilitas akhir juga dijalankan untuk 7 rute kendaraan (`/vehicles/[id]`, `history`, `analytics`, `fuel`, `prep`, `specs`, `settings`): semuanya skor Accessibility **100** (sebelumnya `specs` 96 karena `aria-prohibited-attr`).

## Verifikasi lain (Playwright, viewport mobile)

- **Lebar 320 px:** `document.documentElement.scrollWidth <= clientWidth` di 12 rute (login, garasi, 6 rute kendaraan, riwayat kosong, 404, dan build uji kosong) — tidak ada scroll horizontal.
- **Reduced motion:** `matchMedia('(prefers-reduced-motion: reduce)')` aktif; semua elemen `.motion-*` berdurasi `1e-05s`.
- **Kontras terhitung** (WCAG): badge terang `safe` 4,78, `due` 4,66, `overdue` 5,45; gelap 5,11–8,57; toast error gelap 7,07; error form memakai `bg-overdue/10 text-overdue`. Lighthouse Accessibility 100 di semua halaman utama.

## Tangkapan layar

- `docs/screenshots/phase-6/<layar>-{360,430}-{light,dark}.png` untuk `garasi` (normal), `garasi-kosong`, `riwayat-kosong`, dan `login`.
- `docs/screenshots/phase-6/conditions/`: `halaman-404-360-{light,dark}.png`, `reduced-motion-kosong-360-light.png`, `viewport-320-kosong-light.png`.
- Tangkapan empty state memakai salinan build sementara di luar repo dengan query `getVehicles`/`getMaintenanceHistory` distub agar kosong; tidak ada data pengguna yang ditulis atau dihapus. Tangkapan viewport 360 px tersimpan selebar 345 px karena scrollbar.

## Kriteria selesai

| Kriteria | Status akhir |
| --- | --- |
| Update km dan catat servis < 15 detik | Sudah diukur di Phase 3; tidak diukur ulang di sesi ini |
| FCP < 1,2 detik pada jaringan seluler | **Lulus** — 0,9 s di `/` dan `/login` (Lighthouse mobile) |
| Bisa dipasang ke Home Screen dan membuka data terakhir saat offline | Lulus di Phase 4; tidak diulang di perangkat asli sesi ini |
| Odometer tidak valid tertolak, termasuk catatan mundur | Lulus lewat unit test (51/51) |
| Kontras teks minimal 4,5:1 di terang dan gelap | **Lulus** — Lighthouse Accessibility 100; nilai terendah badge/banner 4,66:1 |
| Semua aksi punya label untuk pembaca layar | **Lulus** — `label-content-name-mismatch` dan `aria-prohibited-attr` hilang; audit Lighthouse 100 |
| Ekspor, hapus, lalu impor mengembalikan seluruh catatan dan foto | Lulus di Phase 5 |
| Tidak ada scroll horizontal pada lebar 320 px | **Lulus** — diverifikasi di 12 rute |

## Yang belum selesai

- Kriteria selesai meminta pengujian di perangkat asli Android dan iPhone; sesi ini hanya menjalankan Chrome headless mobile emulation. Pemasangan PWA dan offline data terakhir belum diulang di perangkat asli.
- Speed Index `/` masih 3,2 s dan TBT 190 ms; masih ada JavaScript yang tidak terpakai, CSS render-blocking, dan TTFB ~440 ms dari server lokal. Belum ada code-splitting/pengurangan bundle pada halaman ini.
- Tombol PWA hanya muncul setelah interaksi pertama (disengaja agar tidak menjadi LCP); pengguna yang baru membuka aplikasi tanpa menyentuh apa pun belum melihat banner instalasi sampai ada interaksi.
- Ilustrasi SVG baru dipakai di 3 layar (garasi kosong, riwayat servis kosong, 404); empty state BBM masih memakai ikon.
- Audit area sentuh dilakukan pada aksi terlihat di 8 layar utama dan tombol tutup dialog/sheet; tombol di dalam form/dialog lain belum diaudit satu per satu.

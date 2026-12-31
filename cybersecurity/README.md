# CyberPath v2.0

Portal dokumentasi pembelajaran keamanan siber berbahasa Indonesia. HTML statis, tidak memerlukan framework, backend, CDN atau build.

## Menjalankan
Buka `index.html` langsung, atau `python -m http.server 8000` dari root dan buka `http://localhost:8000`.

## GitHub Pages
Ekstrak ZIP, unggah seluruh isi root (termasuk folder `assets/` dan `materi/`) ke repository. Settings → Pages → Deploy from a branch → main / root. Jangan unggah folder pembungkus apabila ingin halaman muncul di root repository.

## Struktur
- `index.html` beranda
- `roadmap.html` progres dan checklist
- `materi.html` katalog; `materi/01.html` dst. halaman artikel
- `tools.html`, `karier.html`, `lab.html`, `referensi.html`
- `assets/style.css`, `assets/app.js`, `assets/search-index.js`, SVG diagram dan template laporan

## Menambah materi
1. Salin salah satu file `materi/34.html` menjadi nomor baru, ganti judul, isi, sumber, dan navigasi sebelumnya/berikutnya.
2. Tambahkan link di `materi.html`, `roadmap.html`, dan sidebar halaman materi yang ingin diperbarui.
3. Tambahkan entri ke array `window.CYBER_SEARCH` di `assets/search-index.js`. Untuk checklist, buat ID unik stabil seperti `m35-01` lalu tambahkan ke `window.CYBER_MODULES`.
4. Jangan mengganti ID lama agar progres tetap terbaca. Uji pencarian, link relatif, dan tampilan mobile.

Progres tersimpan pada browser dan path instalasi; ekspor JSON pada roadmap untuk backup. Tidak ada sinkronisasi akun. Impor kompatibel format v1 (ID lama yang dikenal).

## Konten
34 bab, 231 kompetensi, 79 entri tools. Materi dirangkum secara orisinal dari lampiran dan roadmap awal dengan pengembangan. Dokumen asli, arsip HTML mentah, payload dan prosedur penyalahgunaan tidak disertakan. Lihat `referensi.html` untuk pemetaan sumber. Gunakan hanya lab legal. Tautan eksternal dan status sertifikasi perlu ditinjau berkala.

Diagram SVG orisinal dibuat untuk menjelaskan konsep, dapat disunting langsung. Tidak ada aset foto eksternal.

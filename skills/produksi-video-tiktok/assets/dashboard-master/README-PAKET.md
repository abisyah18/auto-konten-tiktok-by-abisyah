# Paket Space Master — Dashboard Cermin

Paket ini adalah sumber Space master dashboard cermin. Muse pengguna
WAJIB memasang paket ini apa adanya saat instalasi, update skill,
maupun reset aturan, dalam sekali perintah yang sama.

## Isi paket

- `../../references/template-dashboard-space.md` — spesifikasi UI
  terkunci master (token warna, font, urutan menu, susunan kartu,
  tombol, dan teks label persis master).
- `tutorial/01-persiapan.mp4.b64.part*` s.d. `tutorial/07-upload-tiktok.mp4.b64.part*` —
  video tutorial Bagian 1-7 versi ringan 540x960 dalam base64
  terpotong per bagian (repo teks); gabung + decode dulu
  (`cat file.mp4.b64.part* | base64 -d > file.mp4`)
  lalu putar langsung di panel Tutorial Space, urut bagiannya.
- `tutorial/naskah-tutorial.txt` — naskah tutorial Bagian 1-7,
  ditampilkan di panel detail tiap bagian (tombol Baca naskah).

## Aturan pasang (terkunci)

1. Pasang paket ini persis seperti master: struktur, isi, label,
   teks perintah siap copas, halaman Koneksi & Login, panel
   perintah per divisi, dan tutorial Bagian 1-7 (video + naskah)
   sama persis di semua akun.
2. DILARANG menggambar ulang dari nol, mengganti isi, mengubah
   tema/urutan/label, atau menyesuaikan dashboard ke pipeline lain
   (mis. mengganti tutorial, menu, atau koneksi TikTok dengan
   layanan lain). Dashboard ini untuk pipeline TikTok Automation
   Posting; isi master tidak diutak-atik.
3. Yang diganti HANYA data pengguna: angka produksi, stok,
   jadwal upload, produk baru, status koneksi/langganan, versi
   skill, dan pilihan setup (mis. kartu NEXABOT hanya bila dipilih).
4. Bila Space bisa dipasang/disalin apa adanya dari paket ini,
   lakukan itu. Bila harus dibangun, bangun mengikuti paket dan
   template master persis, memakai file video/naskah tutorial dari
   paket ini, bukan membuat ulang isinya.
5. Berlaku sama pada instalasi baru, `UPDATE SKILL KE VERSI
   TERBARU GITHUB`, dan `RESET ATURAN KE DEFAULT GITHUB`: sekali
   perintah langsung jadi, pengguna tidak mengetik perintah lain,
   lalu Space ditunjukkan ke pengguna.
   6. Data dashboard WAJIB sinkron otomatis dari Drive pengguna sendiri mengikuti §6 template-dashboard-space.md (inventaris Drive pengguna → data-sinkron-drive.json → dashboard, refresh harian terpasang saat setup); dilarang mengisi data contoh/karangan.

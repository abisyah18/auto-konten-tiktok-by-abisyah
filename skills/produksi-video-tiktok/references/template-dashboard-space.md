# Template Master Dashboard Cermin (Space Muse) — WAJIB SAMA PERSIS

> File ini adalah template master UI dashboard cermin. Setiap Muse
> pengguna yang membuat atau memperbarui Space dashboard WAJIB memakai
> template ini apa adanya: warna, font, urutan menu, susunan kartu,
> tombol, dan teks label di bawah ini TIDAK boleh diganti dengan gaya
> sendiri. Yang boleh berbeda antar pengguna HANYA datanya (angka
> produksi, stok, jadwal, produk, status koneksi, versi skill).
> Bila ada konflik antara selera/gaya bawaan pembuat Space dan file
> ini, file ini yang menang.

## 1. Identitas visual (token desain terkunci)

- Nama Space: `Dashboard Cermin Abi Store`.
- Bahasa UI: Indonesia santai, persis label-label di file ini.
- Tema: elegan navy–ungu–emas, gelap, sama di semua akun.
- Warna (pakai nilai ini, jangan diganti):
  - Latar utama: gradasi `#070B24` (navy sangat gelap) ke `#1B1145`
    (ungu gelap), arah diagonal dari kiri-atas ke kanan-bawah,
    dengan kilau ungu lembut `#3B1D7A` di sudut kanan-atas dan
    bintik sparkle emas sangat tipis.
  - Kartu/panel: `#101736` dengan transparansi ringan di atas latar
    (efek kaca gelap), border 1px `rgba(212,175,55,0.35)` (emas tipis).
  - Kartu aktif/terpilih: border emas penuh `#D4AF37` + bayangan
    emas lembut `0 0 24px rgba(212,175,55,0.18)`.
  - Emas utama (judul aksen, angka besar, ikon, garis): `#D4AF37`;
    emas terang untuk gradasi tombol: `#F2D57E`.
  - Teks utama: `#F6F1E3` (putih krem). Teks sekunder/muted:
    `#A9B2D6`. Teks di atas tombol emas: `#17102E`.
  - Status sukses/aktif: `#3DDC97`. Status peringatan/hampir habis:
    `#FFC24B`. Status gagal/habis: `#FF6B6B`. Warna status hanya
    untuk titik status dan teks status kecil, bukan latar kartu.
- Font (urutan ini, jangan diganti):
  - Judul besar dan judul section: serif elegan
    `'Playfair Display', Georgia, 'Times New Roman', serif`,
    bobot 600–700, warna teks utama, aksen kata kunci emas.
  - Isi, label, tombol, angka: sans
    `'Inter', system-ui, -apple-system, 'Segoe UI', sans-serif`.
  - Angka besar status: sans bobot 800, emas.
- Bentuk: sudut kartu membulat 18–24px; tombol/chip membulat penuh
  (pill); garis pemisah section: garis emas tipis 1px yang memudar
  di ujung kanan; bingkai emas sangat tipis mengelilingi halaman.
- Ikon: garis tipis emas (outline), bukan emoji, bukan ikon warna-warni.
- Tata letak: satu kolom mengalir ke bawah di HP; di layar lebar
  kartu-kartu menjadi grid 2 kolom. Lebar konten maksimum ±1100px,
  padding samping 16–24px. Tidak ada sidebar; navigasi memakai
  baris chip menu di atas (lihat §2).
- Gerak: halus dan ringan saja (fade/slide masuk kartu, kilau emas
  pelan di hero). Tidak ada animasi ramai, tidak ada pop-up iklan.

## 2. Urutan menu (terkunci, jangan diacak/ditambah/dikurangi)

Baris chip menu di paling atas, persis urutan dan label ini:

`Status` · `Perintah cepat` · `Stok` · `Jadwal upload` · `ANALYS` ·
`Tutorial` · `Panel divisi` · `Koneksi & login` · `Skill & aturan`

Chip yang aktif: latar emas gradasi (`#F2D57E` ke `#D4AF37`), teks
`#17102E`. Chip tidak aktif: latar kartu gelap, border emas tipis,
teks krem. Mengetuk chip menggulir ke section-nya (atau membuka
halaman section itu) — urutan section di halaman sama persis dengan
urutan chip di atas.

## 3. Susunan section dan kartu (terkunci)

### 3.1 Hero + Status

- Baris kecil emas di atas judul: ringkasan pipeline pengguna,
  contoh formatnya `TikTok Automation Posting by Abisyah`.
- Judul besar serif: `Status produksi`.
- Tombol pill emas di kanan judul: `Perbarui sekarang`.
- Grid kartu status, urutan persis:
  1. Kartu `Video jadi hari ini`: angka besar emas + teks kecil
     `dari target <target> video`.
  2. Kartu `Langganan NexFlow` (dan Nexabot bila dipilih): status
     besar (mis. `Paket Unlimited AKTIF`), di bawahnya
     `Aktif hingga <tanggal jam> WIB` + hitung mundur sisa waktu;
     bila habis: status merah `Habis` + teks `Produksi berhenti,
     perpanjang dulu untuk lanjut.`
  3. Kartu `Target / antrean`: isi target/antrean yang sedang jalan,
     atau `Kosong — menunggu perintah produksi berikutnya.`
  4. Kartu `Sedang dikerjakan`: produk/divisi yang sedang jalan,
     atau `Standby. Belum ada yang dikerjakan.`
- Di bawah grid: kartu catatan lebar penuh berisi waktu pembaruan
  terakhir dengan format
  `Cermin diperbarui: <tanggal jam> WIB. Angka di sini cermin
  terakhir yang dilaporkan, bukan real-time.`
  dan aturan singkat: `Tidak ada render/upload/topup tanpa perintah
  pengguna.` (sesuaikan isi catatannya, formatnya tetap).
- Boleh ada form kecil `Koreksi angka` untuk membetulkan angka manual;
  bentuknya kartu yang sama, tombol pill emas `Simpan koreksi`.

### 3.2 Perintah cepat

- Judul section serif: `Perintah cepat siap copas`.
- Subjudul muted: `Sekali tap langsung tersalin. Tempel ke chat
  divisi yang sesuai.`
- Tiga tombol/kartu perintah besar, urutan persis:
  1. Chip kecil emas `ANALYS` + judul `Analisa produk ini` + teks
     perintah dalam tanda kutip + label emas `Tap buat salin`.
  2. Chip kecil emas `NEXFLOW` + judul `Buat video` + teks perintah
     + `Tap buat salin`.
  3. Chip kecil emas `UPLOAD TIKTOK` + judul `Upload terjadwal` +
     teks perintah + `Tap buat salin`.
- Sesudah tersalin, label berubah jadi `Tersalin` sesaat, lalu
  kembali. Isi teks perintah mengikuti aturan skill terbaru;
  bingkai kartunya tidak berubah.

### 3.3 Stok

- Judul section serif: `Stok video`.
- Kartu ringkasan: total video jadi belum terupload (angka besar
  emas) + `<jumlah> brand · <jumlah> produk`.
- Kartu per kategori (urutan mengikuti kategori pengguna, mis.
  Batik, Koko, Kaos, Kemeja, Celana): nama kategori + jumlah video,
  dengan bar emas tipis menunjukkan proporsi terhadap total.
- Catatan kecil muted: `Video di folder SUDAH UPLOAD TIKTOK tidak
  dihitung stok.`

### 3.4 Jadwal upload

- Judul section serif: `Jadwal upload`.
- Kartu `Upload berikutnya`: jam besar emas + nama brand/produk +
  tanggal.
- Daftar slot periode berjalan: tiap baris = jam, brand/produk,
  titik status (selesai hijau / menunggu muted / gagal merah).
- Tombol pill garis emas: `Lihat jadwal 3 hari` untuk membuka
  seluruh slot; label berubah `Sembunyikan jadwal` saat terbuka.
- Bila belum ada jadwal: kartu kosong bertuliskan
  `Belum ada jadwal upload. Kasih tugas + jam, atau kuota harian,
  lewat Panel divisi.`

### 3.5 ANALYS

- Judul section serif: `Produk baru`.
- Kartu per produk baru terakhir yang selesai disiapkan ANALYS:
  nama brand/produk, kategori, warna yang disiapkan, status
  (`Siap produksi` / `Sudah ada video`), tanggal disiapkan.
- Bila kosong: `Belum ada produk baru. Kirim link produk ke ANALYS.`

### 3.6 Tutorial

- Judul section serif: `Panduan tutorial`.
- Grid kartu 2 kolom (1 kolom di HP sempit), persis 7 kartu +
  1 kartu penutup, nomor dalam lingkaran garis emas, label dan
  deskripsi persis ini:
  1. `Bagian 1 · Persiapan` — `Siapkan produk, karakter, dan background.`
  2. `Bagian 2 · Login` — `Masuk ke akun-akun yang dipakai produksi.`
  3. `Bagian 3 · Instalasi` — `Pasang skill dan siapkan folder kerja.`
  4. `Bagian 4 · ANALYS` — `Kirim link produk, bahan disiapkan otomatis.`
  5. `Bagian 5 · Pembuatan Video` — `Generate video produk satu per satu.`
  6. `Bagian 6 · Produksi Massal` — `Putaran per 5 antarproduk sampai stok aman.`
  7. `Bagian 7 · Upload TikTok` — `Upload terjadwal realtime, semua brand kebagian.`
  8. Kartu penutup garis putus-putus emas, ikon buku, teks:
     `Tujuh bagian dari persiapan sampai upload terjadwal, urut
     tinggal ikuti.`
- Tiap kartu 1–7 bisa diklik dan membuka panel detail bagian itu:
  pemutar video tutorial bagian tersebut, langkah-langkahnya,
  tombol `Baca naskah` menampilkan naskah lengkapnya, tombol
  perintah siap copas yang relevan bila ada, tombol `Kembali`,
  dan navigasi `Bagian sebelumnya` / `Bagian berikutnya`.

### 3.7 Panel divisi

- Judul section serif: `Panel perintah per divisi`.
- Chip pilihan divisi, urutan persis: `Chat Utama`, `NEXFLOW`,
  `NEXABOT` (hanya bila dipilih saat setup), `EDIT VIDEO`,
  `UPLOAD TIKTOK`, `ANALYS`, `NASKAH`. Chip terpilih = emas penuh.
- Kolom ketik perintah besar (textarea kartu gelap, border emas
  tipis) dengan placeholder
  `Ketik perintah untuk divisi ini…`.
- Tombol pill emas besar: `Kirim perintah`.
- Catatan jujur muted di bawah tombol, persis maknanya:
  `Perintah diteruskan Muse ke chat divisi terkait, bukan chat
  langsung real-time ke VM.`
- Riwayat perintah terakhir di bawahnya: tiap baris = divisi,
  ringkasan perintah, waktu, status pill
  (`Menunggu` muted / `Diteruskan` emas / `Selesai` hijau /
  `Gagal` merah).

### 3.8 Koneksi & login

- Judul section serif: `Koneksi & Login`.
- Kartu konektor, urutan persis: `TikTok`, `NexFlow`, `Nexabot`
  (bila dipilih), `Google Drive`, `Muse`. Tiap kartu: nama
  layanan, titik status + status terakhir
  (`Terhubung` / `Belum terhubung` / `Perlu login ulang`), dan
  keterangan kecil (mis. masa aktif langganan).
- Klik kartu membuka panel login layanan itu: langkah-langkah
  singkat, tombol pill emas `Hubungkan/Login <layanan>`, tombol
  pill garis emas `Cek status`, dan riwayat permintaan dengan
  status `Menunggu` / `Dibuka` / `Selesai` / `Gagal`.
- Catatan jujur di panel, persis maknanya: `Tampilan login dibuka
  Muse di browser VM, kamu login sendiri di halaman resmi
  layanan itu. Dashboard tidak pernah meminta atau menyimpan
  password/OTP. Login QR TikTok dibereskan di chat utama.`

### 3.9 Skill & aturan

- Judul section serif: `Skill & Aturan`.
- Kartu versi: `Versi skill terakhir: <commit/tanggal>` +
  `Update terakhir: <tanggal jam> WIB`.
- Tombol pill emas besar: `Update Skill ke Versi Terbaru GitHub`.
- Tombol pill garis merah tipis: `Reset Aturan ke Default GitHub`,
  dengan konfirmasi persis: `Aturan custom ikut ter-reset. Yakin?`
  dan pilihan `Ya` / `Batal`.
- Catatan muted: `Sekali tap langsung jadi semua: aturan terbaru
  diterapkan dan dashboard ini sekalian diperbarui.`

## 4. Contoh data kosong/generik (ganti dengan data pengguna)

Data awal dashboard pengguna baru memakai bentuk ini; semua angka
nol/kosong sampai Muse pengguna mengisinya dari status aslinya.
JANGAN mengisi data contoh milik pembuat paket atau pengguna lain.

```json
{
  "status": {
    "video_jadi_hari_ini": 0,
    "target_hari_ini": 0,
    "target_antrean": "Kosong — menunggu perintah produksi berikutnya.",
    "sedang_dikerjakan": "Standby. Belum ada yang dikerjakan.",
    "langganan": { "layanan": "NexFlow", "aktif": false, "aktif_hingga": null },
    "diperbarui_pada": null
  },
  "stok": { "total_video": 0, "total_brand": 0, "total_produk": 0, "per_kategori": [] },
  "jadwal_upload": { "berikutnya": null, "slot": [] },
  "produk_baru": [],
  "perintah_divisi": [],
  "koneksi": [
    { "layanan": "TikTok", "status": "belum_terhubung" },
    { "layanan": "NexFlow", "status": "belum_terhubung" },
    { "layanan": "Google Drive", "status": "belum_terhubung" },
    { "layanan": "Muse", "status": "terhubung" }
  ],
  "skill": { "versi_terakhir": null, "update_terakhir": null }
}
```

## 5. Aturan pemakaian template

- Instalasi baru, `UPDATE SKILL KE VERSI TERBARU GITHUB`, dan
  `RESET ATURAN KE DEFAULT GITHUB` semuanya membuat/mem­perbarui
  Space dari template ini dalam perintah yang sama; pengguna tidak
  mengetik perintah lain.
- UI harus sama persis dengan master: token warna/font §1, urutan
  menu §2, susunan kartu dan label §3. Dilarang membuat gaya
  sendiri, mengganti tema, mengacak urutan, atau menambah section
  di luar template tanpa perintah eksplisit pengguna.
- Yang diganti hanya data pengguna (§4 diisi dari status produksi,
  stok Drive, jadwal upload, produk baru, koneksi, dan versi skill
  pengguna itu sendiri) dan pilihan setup-nya (mis. kartu NEXABOT
  hanya tampil bila dipilih).
- Data diperbarui berkala oleh Muse pengguna (mis. tiap jam dan
  saat perubahan besar); tampilkan waktu pembaruan terakhir.
- Dashboard tidak pernah menampilkan/meminta password, OTP, token,
  atau username sensitif, dan tidak menampilkan data pengguna lain.

## 6. Sinkronisasi data otomatis dari Drive pengguna (WAJIB)

Dashboard tiap pengguna WAJIB sinkron otomatis dengan data Drive pengguna itu sendiri — bukan data contoh, bukan data pembuat paket, bukan angka karangan. Mekanismenya terkunci sebagai berikut:

1. **Sumber data tunggal:** folder Drive pengguna (folder bahan produksi pengguna itu). Muse pengguna membaca folder itu lewat konektor Google Drive akun pengguna sendiri.
2. **File data sinkron:** Muse menulis ringkasan hasil hitung ke `data-sinkron-drive.json` di workspace pengguna, berisi minimal: waktu sinkron, stok video belum terupload (total, jumlah brand, per kategori, brand terbanyak), jumlah sudah upload, produk baru terakhir dari ANALYS (harga hanya bila terkonfirmasi, kosong bila belum — jangan mengarang), status koneksi/langganan, dan jadwal upload bila ada. Dashboard membaca file ini; refresh dashboard membaca ulang file terbaru.
3. **Cara hitung stok:** hitung pasangan video+thumbnail (mp4+jpg nama sama) di folder kategori/brand Drive pengguna. Folder `SUDAH UPLOAD TIKTOK` TIDAK dihitung stok. Kategori/brand mengikuti struktur folder pengguna sendiri.
4. **Jadwal sinkron otomatis:** pasang refresh berkala (bawaan harian pagi, mis. ±06.30 waktu pengguna, dan saat perubahan besar: produksi selesai, produk baru siap, upload tayang). Setiap refresh: inventaris ulang Drive pengguna → tulis ulang `data-sinkron-drive.json` → perbarui dashboard → tampilkan waktu sinkron terakhir di kartu status dengan catatan bahwa angka adalah cermin terakhir, bukan real-time.
5. **Instalasi/update/reset:** saat Space dipasang atau diperbarui, sinkronisasi pertama dijalankan saat itu juga dari Drive pengguna, dan jadwal refresh otomatis dipasang dalam perintah yang sama. Pengguna tidak perlu mengetik perintah terpisah.
6. **Kejujuran data:** yang belum terverifikasi dikosongkan dengan teks kosong template, bukan diisi contoh. Dashboard tidak menampilkan password/OTP/token/data pengguna lain.

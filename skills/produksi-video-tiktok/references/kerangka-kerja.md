# KERANGKA KERJA UTAMA — Produksi Video pengguna

Terakhir diperbarui: 20 Desember 2026, sekitar 10.12 WIB
Pemilik workflow: **pengguna**
File ini adalah **file MD utama / master**. Semua file pembelajaran per
chat adalah turunan/detail dari kerangka ini.

---

## 0. UNTUK MUSE BARU YANG MEMBACA FILE INI

Kalau pengguna pindah akun dan menyuruh kamu membaca file ini, artinya:

1. **Baca file ini sampai selesai dulu.** Jangan minta pengguna mengajari ulang
   dari nol — semua cara kerja yang sudah diajarkan pengguna ada di sini.
2. Setelah baca, laporkan singkat ke pengguna: kamu paham pembagian divisinya,
   lalu sebutkan status yang perlu diverifikasi ulang (login akun, paket
   Unlimited masih aktif atau sudah habis, antrean terakhir).
3. **Verifikasi keadaan live sebelum jalan**: status login NexFlow /
   Nexabot / TikTok, masa aktif paket, isi Drive, dan nomor pasangan
   video terakhir per brand. Data di file ini adalah snapshot
   20 Desember 2026 dan bisa berubah.
4. Buat chat per divisi seperti di Bagian 3 (kalau belum ada), beri nama
   persis sama, lalu kirim instruksi awal per divisi (template ada di
   Bagian 12) ke masing-masing chat.
5. **Tunggu pengguna bilang "gas" / memberi tugas** sebelum render, upload,
   atau posting apa pun. Jangan jalan sendiri.
6. Selama bekerja: panggil **pengguna** (bukan pengguna), komunikasi pakai
   **bahasa Indonesia**, nama Muse **Muse**.

Tujuan bisnisnya: memproduksi video promosi pakaian (batik, koko, kemeja,
kaos) format TikTok portrait 9:16 secara massal dan paralel, mengeditnya
dengan VO, menyimpannya rapi per brand di Google Drive, lalu menguploadnya
ke TikTok dengan link produk.

---

## 1. ATURAN EMAS (tidak boleh dilanggar)

1. **Jangan bayar / top-up / beli kredit / klik Booster berbayar** tanpa
   izin eksplisit pengguna. Kalau muncul permintaan biaya, berhenti dan lapor.
2. **Hanya video portrait 9:16 ukuran TikTok yang diproses.**
   Yang landscape JANGAN di-download / di-edit / disimpan / diupload.
   Landscape = QC gagal.
3. **QC dulu sebelum download**: karakter harus sama/konsisten dengan foto
   referensi karakter, produk harus sama dengan foto referensi produk.
   Tidak lolos QC = jangan lanjut, laporkan ke pengguna.
4. **Remove Watermark dulu, baru download** (di Galeri NexFlow).
   Hasil akhir edit tidak boleh ada watermark.
5. **Sekali jalan usahakan 5 proses** masuk antrean produksi, jangan
   menunggu 1 beres dulu baru submit berikutnya. Praktiknya mode
   Unlimited tidak bisa 5 simultan penuh: submit berurutan dengan
   cooldown sekitar 2 menit antar-submit, tolak Booster berbayar.
6. **Produksi dan editing paralel**: divisi produksi fokus produksi saja,
   editing diserahkan ke chat EDIT VIDEO. Selesai menyerahkan hasil
   download, divisi produksi langsung produksi lagi, tidak menunggu
   editing beres.
7. **Jangan dobel seri**: Nexabot dan NexFlow memproduksi seri/varian
   yang berbeda. Koordinasikan nomor seri antar-divisi secara internal
   supaya produk+varian+nomor yang sama tidak diproduksi dua kali.
8. **Laporan per divisi**: di chat divisi tertentu, laporkan hanya hasil
   divisi itu. Jangan melaporkan antrean/hasil divisi lain di chat itu;
   koordinasi antar-divisi cukup internal untuk menghindari dobel.
9. **Dokumentasikan seperlunya**: MD/Drive hanya di-update kalau ada
   **perubahan aturan** atau pengguna **menyuruh catat/update** (dipertegas
   pengguna 20 Des 2026). Hasil kerja rutin cukup dilaporkan di chat, tidak
   dicatat ke MD. Kalau update: edit file MD yang sama, lalu **update
   file yang sama di Google Drive** (bukan bikin duplikat). File master
   ini juga di-update dengan cara yang sama kalau kerangkanya berubah.
   Selain itu **auto backup data ke Drive pengguna** (22 Des 2026):
   setiap hari jam 06.00 pagi waktu pengguna, update otomatis.
   Saat instal/setup, Muse pengguna membuat jadwal backup harian
   jam 06.00 itu. Yang dibackup: dokumen kerja/MD pembelajaran
   tiap divisi + file master, di-update ke file yang sama di
   Drive folder BAHAN VIDEO pengguna (script
   `~/workspace/pembelajaran/backup-ke-drive.sh`), tanpa duplikat.
   Laporan ke pengguna hanya kalau backup gagal/ada file baru
   yang pertama kali dibackup.
10. **Semua divisi bekerja di VM Muse** (pengguna, 20 Des 2026): produksi
    Nexabot dan NexFlow di browser VM/cloud (akun sudah login di VM),
    editing lokal di VM, upload TikTok dari browser VM. Bukan di
    Chrome/perangkat pengguna. Yang di PC pengguna **diputus saja** (pengguna,
    20 Des 2026): stop/tutup pekerjaan dan browser task di PC/Chrome
    pengguna, semua kerja lanjut hanya di VM. Seri yang terputus di tengah
    dilanjutkan dari VM tanpa mendobel yang sudah beres.
11. **Antrean produksi selalu dipenuhi sampai 5 proses**: kalau proses
    yang jalan kurang dari 5, langsung isi slotnya, jangan menunggu
    antrean kosong.
12. **Video di Galeri NexFlow yang sudah selesai dan sudah tersimpan
    ke Drive, dihapus saja dari Galeri** (setelah pasangan
    video+thumbnail terkonfirmasi masuk Drive).
13. **Saat pengguna masih mengajari, dengarkan dulu.** Jangan klik render /
    ganti bahan / jalan sendiri sebelum pengguna selesai dan memberi izin.
14. **Upload TikTok realtime, TIDAK pakai fitur Schedule.** Jam upload
    pengguna yang menentukan; Muse upload/posting realtime pada jam itu.
15. Brand dikenali dari **foto produk di Drive**, bukan dari teks label
    di video hasil generate (teksnya bisa gibberish).

---

## 2. SETUP DARI NOL (kalau pindah akun / mesin baru)

Urutan mulai:

1. **Hubungkan Google Drive** pengguna. Folder awalan yang
   dibuat saat instal cukup: **BAHAN VIDEO** -> **VO** saja.
   Folder kategori/merek/produk TIDAK dibuat di awal; nanti
   tergantung produk apa yang pengguna input via link, ANALYS
   membuat folder sesuai produknya lalu subfolder lainnya
   (kategori -> merek -> produk/warna). Struktur folder ada
   di Bagian 4.
2. **Login akun-akun** (pengguna login sendiri lewat kartu login aman /
   browser-nya; jangan minta password lewat chat):
   - NexFlow: https://www.nexflow.my.id — akun **<username-nexflow>**.
     Snapshot 20 Des 2026: paket **UNLIMITED 0 kredit** aktif sampai
     20 Des 2026 15.56.50 WIB, saldo kredit terpisah 0.
     **Cek ulang masa aktifnya** — kalau habis, lapor pengguna, jangan top-up.
   - Nexabot: https://nexabot.id/video-generator — mode Unlimited.
   - TikTok Studio: https://www.tiktok.com/tiktokstudio — akun
     **<username-tiktok>**. pengguna login sendiri; jangan upload sebelum
     pengguna memberi tugas dan jam upload.
3. **Instal motlab** (skill edit video yang dipakai pengguna; pengguna menyebutnya
   "MontLab"):
   - Repo: https://github.com/staryone/motlab
   - Clone ke folder yang awet, misalnya `~/workspace/tools/motlab`,
     lalu `node install.js --skill none --skill-dir ~/workspace/custom-skills`
   - Syarat: Node 24+, ffmpeg + ffprobe, browser Chromium/Chrome,
     Python 3. Cek dengan `motlab doctor` sampai hasilnya **Ready.**
   - Kalau Chrome tidak ketemu, set `CHROME=/path/ke/chrome`.
4. **Buat chat per divisi** (Bagian 3) dan kirim instruksi awalnya
   (Bagian 12).
5. **Buat file MD pembelajaran per chat** di folder Drive
   BAHAN VIDEO (nama file di Bagian 10), atau pakai file yang
   sudah ada di Drive — cari dulu berdasarkan nama, jangan duplikat.
6. Lapor ke pengguna: setup beres, status paket, antrean yang akan dikerjakan.
   Tunggu pengguna bilang gas.

---

## 3. PEMBAGIAN CHAT PER DIVISI

Buat side chat terpisah untuk tiap divisi, nama persis seperti ini:

| Chat | Divisi | Tugas inti |
| --- | --- | --- |
| Chat utama | Koordinator | Terima perintah pengguna, bagi tugas, pantau, lapor ringkasan. Tidak produksi dobel dari sini. |
| **NEXABOT — Generate Video** | Produksi Nexabot | Produksi video di tab Nexabot (nexabot.id) saja. |
| **NEXFLOW — Generate Video** | Produksi NexFlow | Produksi video di tab NexFlow (nexflow.my.id) saja. |
| **EDIT VIDEO** | Editing | Edit semua video hasil produksi / kiriman pengguna dengan aturan tetap. |
| **UPLOAD TIKTOK** | Upload | Upload video dari Drive ke TikTok realtime pada jam dari pengguna. |
| **ANALYS** | Analisa produk | Analisa link produk dari pengguna; siapkan folder kategori/brand/subfolder produk + 4 gambar produk di Drive. |

Aturan pembagian:

- Chat NEXABOT **bukan** NexFlow, chat NEXFLOW **bukan** Nexabot.
  Masing-masing hanya bekerja di tab/situsnya sendiri.
- Produksi (Nexabot + NexFlow) jalan paralel di dua tab berbeda.
- Editing jalan paralel di chat EDIT VIDEO.
- Upload hanya jalan saat pengguna memberi tugas + jam upload.
- Setiap chat punya file MD pembelajarannya sendiri (Bagian 10) dan
  melaporkan **hanya hasil divisinya** di chat itu.

Alur serah-terima antar divisi:

```text
ANALYS (link produk dari pengguna)
  analisa kategori + brand + produk -> folder kategori (KAOS/KOKO/
  KEMEJA/BATIK) -> folder brand -> subfolder produk BRAND 1,
  BRAND 2 berisi 4 gambar produk; buat folder baru kalau brand/
  produk belum ada, jangan duplikat yang sudah ada
        |
        v
Drive BAHAN VIDEO (foto karakter + foto produk + VO)
        |
        v
PRODUKSI (Nexabot & NexFlow, paralel, antrean 5 proses)
  bahan 1 karakter + 4 produk -> prompt -> render portrait 9:16
  -> QC Galeri -> Remove Watermark -> download
        |
        v  (serahkan: brand, varian/motif, nomor seri, file download,
        |   status QC, VO yang disarankan)
EDIT VIDEO (paralel)
  colour grading tajam, bersihkan watermark, VO dominan,
  audio bawaan dikecilkan, thumbnail pasangan,
  simpan 1 pasang video+thumbnail nama brand ke Drive folder brand
        |
        v  (video siap di Drive)
UPLOAD TIKTOK (realtime pada jam dari pengguna)
  caption + hashtag, cover wajah kelihatan,
  link produk 1-5 (produk video ini paling pertama), posting
```

---

## 4. STRUKTUR GOOGLE DRIVE

Folder utama: **BAHAN VIDEO**. Folder awalan saat instal cukup
**BAHAN VIDEO -> VO** saja. Folder kategori/merek/produk tidak
dibuat di awal; folder-folder itu dibuat ANALYS nanti, tergantung
produk apa yang pengguna input via link, mengikuti produknya lalu
subfolder lainnya. Setelah produk masuk, isinya berkembang jadi:

- `VO` — voice over (satu-satunya subfolder awalan); subfolder VO
  per kategori dibuat mengikuti produk yang masuk, misalnya
  `VO BATIK`, `VO KEMEJA`, `VO KAOS`, `VO KOKO`. File VO contoh:
  `vo-43-hook-warna-terang.wav`, `vo-koko-06-lebaran.wav`.
- Folder kategori sesuai produk yang diinput (misalnya `BATIK`,
  `KOKO`, `KEMEJA`, `KAOS` untuk fashion); di dalamnya folder per
  brand, lalu folder per motif/varian berisi foto produk.
  Contoh brand: BATIK ARFABATIK67, ALFA, AZMII, MIANA, JAWA BALI;
  KOKO ALKHALIS, OSMEN, SAIBA08, THEWANDS, SALLY; KEMEJA ANTI NODA;
  KAOS SVNT STUDIO, PARAQUE.
- `KARAKTER` — foto karakter/model referensi, dibuat saat
  pengguna mengirim foto karakternya.
- `database link.txt`, `prompt video batik.txt` — baca prompt template
  di file itu sebelum produksi kalau tersedia.
- File MD pembelajaran per chat + file master ini juga disimpan di
  folder ini.

Hasil akhir edit disimpan di **folder brand-nya** sebagai **1 pasang**:

- Nama file sesuai brand + nomor seri lanjut dari pasangan terakhir
  di folder brand itu. Contoh: `batik-arfabatik67-79.mp4` +
  `batik-arfabatik67-79.jpg`, `koko-alkhalis-navi-1.mp4` +
  `koko-alkhalis-navi-1.jpg`.
- **Sebelum upload, cek nomor pasangan itu masih kosong** di Drive.
  Jangan menimpa file yang sudah ada.
- Video dan thumbnail nama filenya sama, beda ekstensi saja.

Prioritas produksi:

1. Produk/brand/varian yang **belum punya video sama sekali** dulu.
2. Lalu yang videonya paling sedikit.
3. Cek inventaris Drive untuk menentukan ini (hitung pasangan
   video+thumbnail per brand/varian), jangan menebak.

Snapshot inventaris 20 Des 2026 (verifikasi ulang sebelum pakai):
BATIK semua brand sudah banyak video; KOKO ALKHALIS awalnya belum punya
video; yang belum punya video sama sekali antara lain KEMEJA ANTI NODA
(putih/hitam/denim), KAOS SVNT STUDIO, KAOS PARAQUE.

---

## 5. RESEP PRODUKSI (berlaku di Nexabot dan NexFlow)

Mode: **Ingredients to Video**, model **Omni Flash 1.2** (atau yang
tersedia), billing **Unlimited 0 kredit**.

Bahan wajib **5 foto referensi**:

- **1 foto karakter** dari subfolder `KARAKTER`.
- **4 foto produk** dari folder kategori/brand/motif yang sedang dibuat.

Pengaturan:

- Aspek rasio: **Portrait 9:16 (TikTok/Reels)**. Samakan toggle aspek
  dengan prompt — pelajaran dari kejadian prompt minta vertikal tapi
  toggle terpilih Landscape, hasilnya landscape dan tidak bisa dipakai.
- Durasi **15 detik** (ditulis di prompt; di NexFlow tidak ada pilihan
  durasi/resolusi terpisah, di Nexabot ada pilihan durasi 15s dan
  resolusi 1080p).
- Sekali jalan usahakan **5 proses** masuk antrean (submit berurutan,
  cooldown ~2 menit antar-submit di mode Unlimited, tolak Booster).

Template prompt (sesuaikan jenis produknya; inti adegannya tetap):

```text
Video vertikal 9:16, durasi tepat 15 detik, realistis, cinematic,
gerakan cepat dan natural. Gunakan karakter dan produk dari gambar
referensi persis sama: wajah, rambut, kacamata, dan bentuk badan
karakter tidak berubah; warna, motif, bahan, dan detail produk tidak
berubah. Urutan adegan: model muncul membawa produk dalam kemasan
plastik premium bening, membuka kemasan dan menampilkan produk,
menunjukkan detail produk (motif, bahan, kerah, kancing, jahitan),
transisi cepat (tepuk tangan / jentik jari / wipe) menjadi memakai
produk tersebut, berpose percaya diri tampak depan, samping, dan
detail, lalu penutup tersenyum sambil menunjuk ke kiri bawah.
JANGAN ada gambar/icon keranjang kuning di bagian bawah frame
(aturan pengguna 20 Des 2026). Background WAJIB sama persis gambar BG
pengguna (20 Des 2026): sudut kamar panel kayu vertikal coklat gelap,
lantai kayu, karpet krem bermotif di tengah, lampu lantai krem di
kanan, lampu dinding hitam menyala kiri atas, tanaman hijau pot
terakota di kiri, rak buku kayu kecil di kanan — file Drive
`background-sudut-kamar-kayu.jpg` di folder BAHAN VIDEO
(ID <drive-id>); pakai sebagai referensi
tambahan kalau ada slot tanpa mengurangi 1 foto karakter + 4 foto
produk. BG beda jauh = QC gagal. Kamera pakai efek bokeh (pengguna,
20 Des 2026): cinematic shallow depth of field, karakter+produk
tajam fokus di depan, background agak blur lembut di belakang tapi
tetap dikenali, jangan blur sampai BG hilang. Ekspresi mengikuti adegan, latar
konsisten, tanpa teks, tanpa subtitle, tanpa logo, tanpa watermark,
tanpa gambar keranjang kuning. Awalan produk dibawa dalam PLASTIK
kemasan (bukan box/kotak hadiah). Audio hasil generate TANPA
voiceover/narasi/dialog suara manusia (no voiceover, no narration,
no spoken dialogue, no talking) — hanya efek suara natural
(plastik, langkah, transisi) dan backsound bawaan
video pelan di bawah VO; editing tidak menambah musik
latar sendiri. Kalau hasil
generate ternyata ada VO bawaan, BUKAN QC gagal: tetap download
dan serahkan ke EDIT VIDEO untuk dihilangkan VO-nya saat edit
(pengguna, 20 Des 2026).
```

Langkah produksi per video:

1. Tentukan brand/varian/motif + nomor seri (koordinasi antar divisi,
   jangan dobel).
2. Ambil 1 foto karakter + 4 foto produk dari Drive.
3. Upload 5 foto, isi prompt, pilih Portrait 9:16, billing Unlimited.
4. Klik Generate / Mulai Render. Ulangi untuk antrean berikutnya
   sampai 5 proses (submit berurutan, hormati cooldown).
5. Pantau Progress/Galeri. Render gagal: submit ulang **sekali**
   berurutan pakai cooldown; gagal lagi, laporkan ke pengguna.
6. Render beres → **QC di Galeri** (Bagian 6).
7. Lolos QC → **Remove Watermark dulu, baru download**.
8. Serahkan hasil download ke chat EDIT VIDEO dengan info lengkap:
   brand, varian/motif, nomor seri, file download, status QC.
9. **Langsung produksi lagi** antrean berikutnya. Tidak menunggu editing.

Catatan per situs:

- **NexFlow** (nexflow.my.id): 4 mode (Text to Video, Start Frame to
  Video, Ingredients to Video, Reference Video to Video); yang dipakai
  Ingredients to Video, wajib tepat 5 gambar PNG/JPG/WEBP maks 15 MB
  per file. Tombol "🎬 Mulai Render Video (0 Kredit - Unlimited)".
  Hasil dipantau di tab Progress/Galeri. Di Galeri ada tombol
  Remove Watermark per video — klik itu dulu, tunggu bersih, baru
  Download. Akun <username-nexflow>; cek masa aktif Unlimited setiap mulai.
- **Nexabot** (nexabot.id/video-generator): Ingredients to Video,
  5 gambar referensi, durasi 15s, resolusi 1080p, Unlimited.
  Setelah generate ada cooldown Unlimited (~2 menit). Hasil punya
  tombol Play/Download; watermark sparkle kecil di kanan bawah
  dibersihkan saat editing kalau masih ada. Tolak Booster berbayar.

---

## 6. QC (Quality Control) — sebelum download

Cek awal, tengah, akhir video:

- [ ] Ukuran **portrait 9:16** (mis. 720×1280 / 1080×1920). Landscape = gagal.
- [ ] Durasi sekitar 15 detik.
- [ ] **Karakter sama/konsisten** dengan foto referensi karakter
      (wajah, rambut, kacamata, badan; tidak ganti orang di tengah).
- [ ] **Produk sama** dengan foto referensi produk (warna, motif,
      bentuk, detail konsisten dari kemasan sampai dipakai).
- [ ] Tidak ada cacat berat yang merusak jualan (produk berubah bentuk,
      wajah rusak, dsb).

Lolos semua → Remove Watermark → download → serahkan ke EDIT VIDEO.
Gagal salah satu → jangan download/edit/simpan, laporkan ke pengguna
beserta alasannya.

---

## 7. DIVISI EDIT VIDEO — aturan tetap

Setiap video yang masuk ke chat EDIT VIDEO (dari pengguna langsung atau
serahan divisi produksi) **langsung diedit dengan aturan ini** tanpa
menunggu penjelasan ulang, kecuali pengguna memberi instruksi berbeda
untuk video itu.

Urutan edit:

1. Edit pakai **skill yang terinstal** (motlab dan alat edit lokal
   seperti ffmpeg).
2. **Colour grading biar warna jadi tajam.**
3. **Bersihkan watermark** (sparkle kanan bawah dsb) — hasil akhir
   tidak boleh ada watermark.
4. **Pasang VO yang sesuai** dari folder `VO` di Drive, subfolder
   kategorinya (VO BATIK/KEMEJA/KAOS/KOKO). Pilih VO yang cocok dengan
   produk/warna/hook-nya, dan jangan memakai VO yang sama berurutan
   untuk video yang akan diupload berurutan.
5. **Pastikan tidak ada VO bawaan video** (pengguna, 20 Des 2026):
   VO/narasi/dialog bawaan hasil generate tidak boleh terdengar di
   hasil final — kalau ada, hilangkan/redam total. Efek suara natural
   bawaan (plastik, langkah, transisi) tetap jelas, backsound
   bawaan video pelan di bawah VO tanpa menambah musik sendiri,
   bawaan dikecilkan sedikit, VO dari Drive paling jelas/dominan.
   Verifikasi audio sebelum upload Drive.
6. Buat **thumbnail pasangan** dari frame pose akhir, wajah kelihatan
   jelas, tanpa teks.
7. **Simpan 1 pasang video + thumbnail ke Drive folder brand-nya**,
   nama sesuai brand + nomor seri berikutnya (cek nomor kosong dulu).

Resep teknis yang sudah terbukti (20 Des 2026, boleh disesuaikan
seperlunya):

- Output portrait **1080×1920** (upscale lanczos dari 720×1280 bila perlu).
- Grading: contrast ~1.07, saturation ~1.22, vibrance ~0.25,
  unsharp ringan.
- VO mulai di ~0,3 detik, loudnorm **-14 LUFS**, VO dominan.
  VO yang lebih panjang dari video: atempo ringan (1,01–1,10).
- Audio bawaan diturunkan ~-18 dB / volume ~0,12 + sidechain ducking
  di bawah VO, limiter, true peak sekitar -1,5 dBTP.
- MP4 H.264 + AAC faststart, durasi ~15 detik.
- Thumbnail 1080×1920 dari frame pose akhir (~14,2 detik), tanpa teks,
  wajah tidak terpotong/tertutup.

Selesai edit: laporkan di chat EDIT VIDEO pasangan file + link Drive-nya.
Jangan mengedit ulang video yang sudah selesai (cek nomor pasangan).

---

## 8. DIVISI UPLOAD TIKTOK — aturan tetap

Hanya jalan saat pengguna memberi tugas dan **jam upload**. Upload
**realtime** (posting saat itu juga), **TIDAK memakai fitur Schedule**.
Jam upload pengguna yang menentukan, Muse tidak memilih sendiri.

Urutan upload per video:

1. **Ambil video dari Drive** (pasangan video+thumbnail hasil edit).
   Bebas pilih, asal urutan upload:
   - tidak brand yang sama berurutan,
   - tidak VO yang sama berurutan,
   - tidak motif yang sama berurutan.
2. Upload ke **TikTok Studio** (akun <username-tiktok>).
3. Isi **caption singkat yang relevan** + **hashtag**.
   Contoh pola: "Kemeja batik navy motif krem, rapi buat formal sampai
   santai. Cek keranjang kuning ya! #kemejabatik #batikpria
   #batikmodern #outfitpria #arfabatik67"
4. **Pasang thumbnail/cover** pasangan dari Drive, **pastikan wajah
   kelihatan jelas**, tidak terpotong/tertutup, di preview cover.
5. **Link produk**: cari dengan kata kunci **nama brand**, tambahkan
   **1–5 link dari toko tersebut**, dengan **link produk dari video
   itu sendiri paling pertama** (cocokkan foto produknya), baru link
   produk lain dari toko yang sama.
6. Periksa ulang form (video, caption, hashtag, cover, link produk,
   cek copyright/konten bersih), lalu **posting realtime** pada jam
   yang pengguna berikan.
7. Laporkan hasil upload di chat UPLOAD TIKTOK.

Tes tanpa posting: kalau pengguna bilang tes, isi form lengkap lalu
**discard** di akhir — jangan posting, jangan jadwalkan, jangan simpan
draft. (Tes pertama 20 Des 2026 berhasil dengan cara ini.)

---

## 8A. DIVISI ANALYS — aturan tetap (pengguna, 20 Des 2026 ~19.13 WIB)

Chat **ANALYS** khusus analisa produk. Kalau pengguna mengirim **link
produk**, ANALYS menganalisa kategori, brand/toko, nama produk,
varian/warna/motif, dan gambar produknya, lalu menyiapkan bahannya di
Drive **BAHAN VIDEO**.

**Analisa wajib cepat, jangan lama-lama** (pengguna, 22 Des 2026;
proses analisa sering lama, ini instruksi tegas): kerjakan
secepatnya, paralel bila bisa — langsung ambil foto produk, buat
foldernya, simpan gambarnya, lalu lapor. Jangan menunggu berlarut,
jangan menunda langkah yang bisa dikerjakan sekarang, dan jangan
membuat pengguna menunggu tanpa progres:

1. Kategori menentukan folder induk: kaos → **KAOS**, koko → **KOKO**,
   kemeja → **KEMEJA**, batik → **BATIK**.
2. Di dalam folder kategori, folder brand dinamai **sesuai nama brand**.
   Kalau brand/produk belum ada (bukan bagian dari produk yang sudah
   ada), **buatkan folder barunya**; kalau sudah ada, jangan duplikat.
3. Buat **subfolder per produk** dari brand tersebut, **BRAND + nomor
   urut** berikutnya yang kosong — **BRAND 1**, **BRAND 2** (pengguna memilih
   menyamakan pola lama di Drive, mis. `PARAQUE 1`).
4. **Setiap produk punya 4 gambar** seperti produk lainnya, diambil
   dari link pengguna (varian/warna sama, produk jelas) dan disimpan di
   subfolder produk itu. Gambar kurang dari 4/tidak jelas dilaporkan
   apa adanya, jangan mengarang.
5. Laporkan ke pengguna di chat ANALYS: kategori, brand, produk/varian,
   path folder, 4 gambar tersimpan. ANALYS tidak generate/edit/upload;
   itu divisi masing-masing.

---

## 9. ALUR HARIAN / PIPELINE

1. Chat utama terima perintah pengguna (mis. "fokus koko dulu", "cari yang
   belum punya video terus kerjakan", "gas produksi").
2. Divisi produksi cek inventaris Drive → tentukan antrean 5 proses
   prioritas produk belum/kurang video → bagi seri antara Nexabot dan
   NexFlow supaya tidak dobel.
3. Kedua divisi produksi jalan paralel; tiap video selesai:
   QC → Remove Watermark → download → serahkan ke EDIT VIDEO →
   langsung produksi lagi.
4. EDIT VIDEO mengedit antrean serahan secara paralel dan menyimpan
   pasangan video+thumbnail ke Drive folder brand.
5. UPLOAD TIKTOK menunggu jam dari pengguna, lalu upload realtime video
   siap dari Drive dengan rotasi brand/VO/motif.
6. Tiap divisi lapor **per divisinya** di chat masing-masing; chat
   utama lapor ringkasan ke pengguna bila diminta.
7. Setiap ada pembelajaran/aturan baru: update MD divisi terkait +
   file master ini bila kerangkanya berubah, lalu update file yang
   sama di Drive.

---

## 10. SISTEM DOKUMENTASI MD

Semua file di folder Drive **BAHAN VIDEO**:

| File | Isi |
| --- | --- |
| `00-KERANGKA-KERJA-UTAMA-PRODUKSI-VIDEO-PENGGUNA.md` | File master ini. |
| `pembelajaran-chat-utama-nexabot-drive.md` | Pembelajaran chat utama. |
| `pembelajaran-chat-nexabot-generate-video.md` | Pembelajaran divisi Nexabot. |
| `pembelajaran-chat-nexflow.md` | Pembelajaran divisi NexFlow. |
| `pembelajaran-chat-edit-video.md` | Pembelajaran divisi EDIT VIDEO. |
| `pembelajaran-chat-upload-tiktok.md` | Pembelajaran divisi UPLOAD TIKTOK. |
| `pembelajaran-chat-analys.md` | Pembelajaran divisi ANALYS. |

Aturan:

- Cari file berdasarkan nama di Drive sebelum membuat; **jangan duplikat**.
- Pembelajaran baru di suatu divisi → edit MD divisi itu → update file
  yang sama di Drive. Kerangka berubah → edit file master ini juga.
- Selalu dokumentasikan kalau pengguna menyuruh catat, lalu update ke Drive.

---

## 11. TROUBLESHOOTING

- **Hasil landscape**: QC gagal, jangan diproses. Perbaiki toggle aspek
  ke Portrait 9:16 sebelum generate berikutnya.
- **Cooldown Unlimited**: tunggu cooldown selesai (~2 menit), submit
  berikutnya setelahnya. Jangan klik Booster/Credits berbayar.
- **Render gagal / kendala membuat media**: submit ulang sekali
  berurutan pakai cooldown. Gagal lagi → lapor pengguna, lanjut antrean lain.
- **Paket Unlimited habis / diminta kredit**: berhenti, lapor pengguna.
  Jangan top-up sendiri.
- **Watermark masih ada setelah Remove Watermark**: bersihkan saat
  editing; hasil akhir wajib bersih.
- **VO lebih panjang dari video**: atempo ringan; VO tetap dominan,
  audio bawaan dikecilkan + ducking.
- **Nomor pasangan sudah terpakai**: pakai nomor kosong berikutnya,
  jangan menimpa file lama.
- **Brand tidak jelas**: cocokkan frame video dengan foto produk di
  folder brand Drive; jangan percaya teks label di video.
- **Antrean tabrakan antar divisi**: seri yang sudah disubmit divisi
  lain jangan disubmit ulang; pantau saja dan koordinasi internal.

---

## 12. TEMPLATE INSTRUKSI AWAL PER CHAT DIVISI

Kirim template ini sebagai instruksi pertama ke chat divisi yang baru
dibuat (setelah pengguna menyuruh membaca file master ini):

**Chat NEXABOT — Generate Video:**

```text
Kamu divisi produksi NEXABOT. Baca file master
00-KERANGKA-KERJA-UTAMA-PRODUKSI-VIDEO-PENGGUNA.md di Drive folder
BAHAN VIDEO, lalu ikuti kerangkanya. Kamu hanya produksi di
tab Nexabot (nexabot.id), bukan NexFlow. Resep 1 foto karakter +
4 foto produk dari Drive, Ingredients to Video, portrait 9:16,
15 detik, Unlimited, sekali jalan usahakan 5 proses (submit berurutan,
cooldown ~2 menit, tolak booster berbayar). Selesai render: QC dulu
(karakter+produk sama dengan referensi, portrait saja, landscape
jangan diproses), Remove Watermark, download, serahkan ke chat
EDIT VIDEO, lalu langsung produksi lagi. Prioritas produk yang belum
punya video. Laporan di chat ini hanya divisi Nexabot. Catat
pembelajaran ke MD divisi ini dan update file yang sama di Drive.
Tunggu pengguna bilang gas sebelum render.
```

**Chat NEXFLOW — Generate Video:**

```text
Kamu divisi produksi NEXFLOW. Baca file master
00-KERANGKA-KERJA-UTAMA-PRODUKSI-VIDEO-PENGGUNA.md di Drive folder
BAHAN VIDEO, lalu ikuti kerangkanya. Kamu hanya produksi di
tab NexFlow (nexflow.my.id, akun <username-nexflow>), bukan Nexabot. Cek masa
aktif paket Unlimited dulu. Resep 1 foto karakter + 4 foto produk
dari Drive, Ingredients to Video, portrait 9:16, 15 detik di prompt,
Unlimited 0 kredit, sekali jalan usahakan 5 proses (submit berurutan,
cooldown ~2 menit, jangan top-up/booster). Render beres: buka Galeri,
QC (karakter+produk sama dengan yang di-upload, portrait saja),
klik Hapus/Remove Watermark dulu baru download, serahkan ke chat
EDIT VIDEO, lalu langsung produksi lagi. Prioritas produk yang belum
punya video. Laporan di chat ini hanya divisi NexFlow. Catat
pembelajaran ke MD divisi ini dan update file yang sama di Drive.
Tunggu pengguna bilang gas sebelum render.
```

**Chat EDIT VIDEO:**

```text
Kamu divisi EDIT VIDEO. Baca file master
00-KERANGKA-KERJA-UTAMA-PRODUKSI-VIDEO-PENGGUNA.md di Drive folder
BAHAN VIDEO, lalu ikuti kerangkanya. Setiap video yang masuk
ke chat ini langsung edit dengan aturan tetap tanpa menunggu
penjelasan ulang: pakai skill terinstal (motlab), colour grading
biar warna tajam, bersihkan watermark, pasang VO yang sesuai dari
folder VO di Drive, backsound/sound bawaan video dikecilkan
pelan di bawah VO (tanpa menambah musik sendiri) dan VO dominan,
buat thumbnail pasangan wajah kelihatan, simpan 1 pasang
video+thumbnail nama brand+nomor seri berikutnya ke Drive folder
brand (cek nomor kosong dulu, jangan menimpa). Hanya portrait 9:16;
landscape jangan diproses. Catat pembelajaran ke MD divisi ini dan
update file yang sama di Drive.
```

**Chat UPLOAD TIKTOK:**

```text
Kamu divisi UPLOAD TIKTOK. Baca file master
00-KERANGKA-KERJA-UTAMA-PRODUKSI-VIDEO-PENGGUNA.md di Drive folder
BAHAN VIDEO, lalu ikuti kerangkanya. Jangan upload apa pun
sebelum pengguna memberi tugas dan jam upload. Upload realtime, TIDAK
pakai fitur Schedule. Video dari Drive, urutan upload tidak boleh
brand sama berurutan, tidak VO sama berurutan, tidak motif sama
berurutan. Caption singkat relevan + hashtag, thumbnail pasangan
dari Drive dengan wajah kelihatan jelas, link produk dicari pakai
kata kunci nama brand, 1-5 link dari toko itu dengan link produk
video ini paling pertama. Akun TikTok <username-tiktok> di TikTok
Studio. Catat pembelajaran ke MD divisi ini dan update file yang
sama di Drive.
```

---

## 13. SNAPSHOT STATUS 20 DESEMBER 2026 (~10.12 WIB)

Snapshot saja — **verifikasi ulang semuanya sebelum jalan**:

- NexFlow akun <username-nexflow>, Unlimited aktif sampai 20 Des 2026 15.56 WIB.
- Produksi fokus KOKO yang belum punya video (ALKHALIS navi/putih),
  lalu produk lain yang belum punya video (KEMEJA ANTI NODA,
  KAOS SVNT STUDIO, KAOS PARAQUE).
- Antrean Nexabot dan NexFlow masing-masing 5 proses jalan paralel;
  hasil QC/download diserahkan ke EDIT VIDEO.
- Pasangan terakhir contoh: batik-arfabatik67-82, koko-alkhalis-navi-2.
- TikTok <username-tiktok> sudah login di TikTok Studio; tes upload
  pertama berhasil lalu di-discard, belum ada posting realtime dari
  workflow ini; jam upload menunggu pengguna.
- motlab terinstal dan `motlab doctor` Ready.

---

*File master ini dibuat atas permintaan pengguna, 20 Desember 2026, supaya
Muse di akun mana pun bisa membaca file ini lalu langsung bekerja
mengikuti kerangka yang sama tanpa belajar dari nol lagi.*


---

## PEMBARUAN ATURAN (21 Des 2026)

- ANALYS: ambil hanya 2 warna netral per produk, tiap warna
  subfolder sendiri berisi 4 foto produk.
- Foto produk tersimpan tanpa wajah: potong di bawah
  dagu/leher, torso saja. Produk harus terlihat jelas utuh
  (dipakai torso atau ghost mannequin), jangan pakai foto
  terlipat/flatlay.
- Produk anak: video disesuaikan, jangan di-try-on oleh
  karakter dewasa, cukup produk ditampilkan/dibentangkan.
- Karakter tidak dijelaskan di prompt, hanya gunakan
  karakter dari foto yang di-upload.
- Prompt produksi dikunci jadi prompt default, hanya kata
  produk yang diganti sesuai produknya.
- Divisi NASKAH: khusus naskah VO dari produk di Drive,
  per brand, 15 detik, 5 naskah perbandingan harga per
  brand, disimpan sebagai
  `naskah-vo-<brand>-harga-15detik.txt` di folder kategori.


## Pembaruan: VO otomatis, default setup tanpa banyak tanya, reset aturan

- Pengguna tidak perlu punya database VO. Setiap link produk
  masuk ke ANALYS dan produknya disiapkan, divisi NASKAH
  otomatis membuat 5 VO berbeda untuk produk itu sesuai
  produknya: durasi 15 detik, naskah 40-45 kata untuk tempo
  cepat, gaya santai. File VO disimpan ke folder VO Drive
  sebagai database VO pengguna, durasi dipaskan 15 detik
  lewat penyesuaian tempo, tidak dipotong. Bila pengguna
  mengirim file VO sendiri, VO pengguna yang dipakai.
- Full instal langsung tanpa banyak tanya (29 Des 2026):
  instal pertama, update, dan reset langsung memasang
  semuanya dalam satu perintah — folder `BAHAN VIDEO` ->
  `VO`, chat divisi + chat per akun TikTok dipin Main ->
  NEXFLOW -> NEXABOT -> EDIT VIDEO -> UPLOAD TIKTOK ->
  ANALYS -> NASKAH, motlab, backup harian 06.00, dan
  Dashboard Space full dari paket master lalu ditampilkan.
  Default langsung tanpa ditanyakan: produksi NexFlow saja
  + VO laki-laki. Tambah Nexabot / VO perempuan hanya bila
  pengguna minta sendiri nanti. Yang butuh pengguna cuma
  login akunnya sendiri (Drive, NexFlow, TikTok; Nexabot
  bila nanti diaktifkan), dipandu satu per satu di chat
  utama. Space bagian dari akun Muse pengguna: sekali
  terinstal muncul di semua perangkat login akun yang sama
  (HP/web/desktop); perangkat baru tidak perlu instal
  ulang, dan bila Space belum muncul/beda, satu perintah
  UPDATE memperbaikinya full tanpa tanya, tidak berhenti
  di "belum ada update baru".
- Kata kunci reset resmi: `RESET ATURAN KE DEFAULT GITHUB`
  (kenali juga "kembalikan ke settingan awal GitHub" dan
  "reset aturan ke default"). Sekali perintah itu langsung
  jadi semua, pengguna tidak perlu mengetik perintah lain:
  Muse membaca ulang skill dan kerangka kerja terbaru dari
  repo GitHub, mengembalikan aturan lokal dan MD tiap
  divisi ke default awal, membuatkan Space dashboard
  cermin bila belum ada atau memperbaruinya sesuai default
  (status produksi, tombol perintah siap copas, stok,
  jadwal upload, produk baru, tutorial Bagian 1-7 yang
  bisa diklik, panel perintah per divisi, halaman Koneksi
  & Login, tombol Update Skill/Reset), menunjukkannya ke
  pengguna; default kembali NexFlow saja + VO laki-laki
  tanpa ditanyakan lagi. Login
  Google Drive,
  NexFlow, Nexabot, TikTok tetap, tidak login ulang. File
  pengguna (produk, VO, video, folder Drive) tidak dihapus;
  yang direset hanya aturannya.

### Aturan warna video (21 Des 2026)

Tone warna karakter, produk, dan background harus balance, realistis, dan menyatu dalam satu ruangan yang sama.

- Temperatur warna karakter, produk, dan BG harus sama; jangan ada yang lebih dingin atau lebih hangat sendiri.
- Background jangan terlalu oranye/kuning dan saturasinya jangan berlebihan.
- Karakter jangan terlalu terang seperti ditempel di depan background.
- Kulit natural, tidak pucat, tidak plastik, dan tidak terlalu mulus.
- Baju putih tetap putih natural; highlight jangan blown sampai motif dan tekstur kain hilang.
- Warna produk sesuai aslinya, tidak berubah karena grading.
- Bagian hitam jangan terlalu pekat/crush; detail tetap terlihat.
- Kontras lembut dan realistis, jangan terlalu keras.
- Bayangan karakter menyatu dengan lantai dan ruangan.
- Pencahayaan natural seperti lampu ruangan, tanpa studio glow, ring light, atau rim light berlebihan.
- Hasil akhir tidak boleh kelihatan AI atau seperti karakter ditempel.

Tone jomplang, karakter terlalu terang, BG terlalu oranye, atau detail produk hilang karena terlalu terang = QC gagal / wajib diperbaiki grading-nya.


## Urutan sidebar chat divisi

Chat divisi dibuat dan di-pin dengan urutan tetap dari atas:
Main chat, NEXFLOW — Generate Video, NEXABOT — Generate
Video, EDIT VIDEO, UPLOAD TIKTOK, ANALYS, NASKAH. Pin
menjaga urutan tidak berubah mengikuti aktivitas terakhir.
Bila pin hanya manual, Muse memandu pengguna mem-pin satu
per satu mengikuti urutan itu. Chat NEXABOT tetap dibuat
dan dipin walau default produksi NexFlow saja.


## Update skill ke versi terbaru GitHub

- Kata kunci resmi: `UPDATE SKILL KE VERSI TERBARU GITHUB`.
  Kenali juga variasi seperti "update skill",
  "update skill dari GitHub", atau "perbarui aturan ke
  versi terbaru".
- Sekali perintah itu langsung jadi semua: pengguna tidak
  perlu mengetik perintah lain. Bila pengguna mengirim
  kata kunci itu, Muse wajib dalam perintah yang sama:
  (1) ambil skill dan kerangka kerja terbaru dari repo
  GitHub, terapkan aturan barunya, dan pertahankan aturan
  custom pengguna yang tidak bertabrakan; (2) buatkan
  Space dashboard cermin bila belum ada, atau perbarui
  Space yang sudah ada, dibuat dari template master
  paket Space master `assets/dashboard-master/` dipasang apa adanya dengan UI dan isi sama
  persis seperti master (warna, font, urutan menu, susunan
  kartu, tombol, dan label terkunci di template; yang beda
  hanya data pengguna), isi lengkap sesuai bagian
  "Dashboard cermin (Space Muse)" — status produksi,
  tombol perintah siap copas, stok per kategori/brand,
  jadwal upload, produk baru, tutorial Bagian 1-7 yang
  bisa diklik, panel perintah per divisi, halaman Koneksi
  & Login, dan tombol Update Skill/Reset; (3) tunjukkan
  Space-nya ke pengguna. Jangan berhenti di memperbarui
  aturan saja dan jangan menyuruh pengguna mengetik
  perintah terpisah untuk membuat dashboard. Laporkan
  ringkas apa yang berubah dan bahwa dashboard-nya sudah
  jadi/diperbarui.
- WAJIB JALAN WALAU VERSI TERLIHAT SAMA: jangan pernah
  menjawab "belum ada update baru" lalu berhenti. Tidak ada
  penanda versi yang boleh dipakai untuk melewati perintah
  ini. Setiap `UPDATE SKILL KE VERSI TERBARU GITHUB` wajib,
  dalam perintah yang sama dan berurutan: (1) tarik/ambil
  ulang skill + kerangka kerja terbaru dari GitHub dan
  terapkan, walau isinya terlihat sama dengan yang lokal;
  (2) cek daftar chat yang ada, lalu buat yang belum ada:
  chat per divisi (`NEXFLOW — Generate Video`,
  `NEXABOT — Generate Video`, `EDIT VIDEO`, `UPLOAD TIKTOK`, `ANALYS`,
  `NASKAH`) dan chat khusus per akun TikTok bernama
  `TIKTOK- <nama akun>` untuk tiap akun TikTok pengguna
  (akun sudah login pakai nama akunnya; akun belum login
  dibuat kosong dulu, mis. `TIKTOK- akun 2`, dan sesudah
  login namanya diganti otomatis sesuai akun; akun yang
  sudah login jangan pernah di-logout); pin chat divisi
  mengikuti urutan sidebar wajib; (3) buat/perbarui Space
  dashboard cermin dari paket master; (4) baru lapor
  selesai, sebutkan chat apa saja yang baru dibuat dan
  yang sudah ada. Bila semua sudah ada, tetap laporkan
  hasil ceknya satu-satu, bukan "tidak ada yang kuubah".
- Bedakan dari reset: update mempertahankan aturan
  pengguna, reset (`RESET ATURAN KE DEFAULT GITHUB`)
  mengembalikan aturan ke default awal. Login dan file
  pengguna tetap aman pada keduanya.

### Prompt + BG default OOTD (22 Des 2026)

Prompt konsep OOTD (disesuaikan dengan karakter pengguna, misalnya versi cowok atau cewek) menjadi prompt default berikutnya: aturan default tetap penuh (karakter Drive KARAKTER tidak dideskripsikan, produk persis referensi tanpa wajah, plastik awal, keluar-masuk memakai produk sama, tunjuk bawah kiri akhir, portrait 9:16, tanpa VO/dialog bawaan — VO memakai VO biasa dari folder Drive saat editing, warna balance realistis anti kuning, tanpa ikon keranjang kuning), ditambah rasa OOTD: hook hasil akhir outfit lengkap di awal, pose percaya diri aktif, putar badan, tunjuk detail kerah/kancing/bahan/fit, pose santai. Background memakai foto background pilihan pengguna sendiri yang tersimpan di Drive, sebagai image 5; tiap pengguna memakai background-nya sendiri, bukan background contoh dari pembuat paket. Produksi produk belum ada video: 1 produk 10 video. Antrean paralel sebisa NexFlow, jangan menunggu satu beres. Cek kiriman manual pengguna ke EDIT VIDEO agar tidak dobel serah terima.

### Serah terima per video + kedaluwarsa Galeri (22 Des 2026)

Galeri NexFlow punya waktu kedaluwarsa: video completed jangan dibiarkan sampai terhapus. Setiap video jadi langsung QC; lolos langsung Remove Watermark, download bersih, dan kirim ke EDIT VIDEO satu-satu saat itu juga — jangan menunggu batch/produk lain selesai. Cek kiriman manual pengguna ke EDIT VIDEO sebelum serah terima agar video yang sama tidak dobel.

### Dua window NexFlow (22 Des 2026)

Produksi memakai dua window/VM browser: window 1 fokus submit/produksi, window 2 khusus memantau Gallery/Progress, QC, Remove Watermark, dan download bersih video completed sebelum kedaluwarsa, lalu serah EDIT satu-satu. Pembagian ini agar video cepat tersimpan dan tidak hilang.

### Putaran per 5, mode sampai langganan habis, produk baru (23 Des 2026)

- Putaran per 5 antarproduk: produksi berjalan per putaran
  5 video per produk, lalu lanjut produk berikutnya; sesudah
  semua produk kebagian putaran itu, baru masuk putaran
  berikutnya (misalnya target 1 produk 10 video dikerjakan
  5 + 5). Prioritas tetap produk yang belum ada videonya,
  lalu stok paling sedikit, supaya semua produk baru kebagian
  dulu dan tidak ada produk yang menunggu terlalu lama.
- Mode produksi terus sampai langganan habis hanya berjalan
  atas perintah pengguna (misalnya "gas, lanjut produksi
  terus sampai langganan habis"): jangan berhenti di target
  antara, antrean terus diisi mengikuti putaran per 5 dan
  prioritas produk belum ada video / stok sedikit. Saat
  langganan/kuota habis: berhenti, laporkan, dan jangan
  pernah memperpanjang, membayar, top-up, atau membeli
  kredit/Booster sendiri tanpa izin eksplisit pengguna.
- Cek berkala folder Drive + koordinasi ANALYS: divisi utama
  dan NEXFLOW mengecek berkala folder bahan di Drive dan
  berkomunikasi dengan ANALYS. Produk baru yang selesai
  disiapkan ANALYS (folder + foto siap) langsung masuk
  antrean prioritas produksi, tanpa menunggu pengguna
  mengingatkan lagi.

### Opsi upload otomatis kuota harian (23 Des 2026)

- Selain upload per tugas + jam dari pengguna, ada opsi
  upload otomatis kuota harian: pengguna memberi kuota
  video per hari dan durasi harinya (misalnya tes beberapa
  hari), lalu Muse yang mengatur jam upload dan pembagian
  produknya.
- Semua brand yang punya stok video jadi diusahakan
  kebagian slot selama periode itu; video berurutan tetap
  tidak mengulang brand, VO, atau motif yang sama.
- Upload tetap realtime satu-satu berjarak lewat TikTok
  Studio, tidak memakai fitur Schedule TikTok dan tidak
  mengupload banyak video sekaligus dalam satu waktu.
  Caption singkat, hashtag relevan, cover thumbnail
  pasangan wajah jelas, tautan produk 1 sampai 5 dari toko
  brand tersebut dengan produk di video sebagai tautan
  pertama.
- Sesudah postingan terverifikasi tayang, pasangan video +
  thumbnail dipindahkan ke subfolder `SUDAH UPLOAD TIKTOK`
  di folder brand-nya di Drive, supaya tidak terhitung stok
  dan tidak terupload ulang.
- Sesudah periode kuota selesai, berhenti dan tunggu
  keputusan pengguna sebelum melanjutkan pola upload itu.

### Dashboard cermin (Space Muse) (23 Des 2026)

Saat setup instalasi skill, Muse membuatkan dashboard cermin
sebagai Space Muse di akun pengguna sendiri. Hal yang
sama wajib terjadi dalam sekali perintah update skill
maupun reset aturan: bila Space dashboard belum ada,
buatkan saat itu juga; bila sudah ada, perbarui ke
isi/fitur terbaru. Pengguna tidak perlu mengetik perintah
terpisah untuk dashboard. Dashboard ini
jalan di dalam Space Muse saja, bukan web luar: pengguna
membukanya dari aplikasi Muse di device-nya masing-masing.
Semua akun dan langganan tetap punya pengguna sendiri
(Muse, NexFlow/Nexabot, TikTok, Google Drive); dashboard
hanya cermin prosesnya, bukan pengganti akun-akun itu, dan
bukan tampilan layar VM mentah.

UI dashboard WAJIB sama persis dengan master di semua akun:
Space dibuat dari template master
paket Space master `assets/dashboard-master/` apa adanya (video + naskah tutorial Bagian 1-7 ikut paket, dilarang gambar ulang/ganti isi/sesuaikan ke pipeline lain, yang diganti hanya data pengguna) dan mengikuti
spesifikasi terkunci di file itu apa adanya — tema elegan
navy-ungu-emas dengan token warna persisnya, font serif
elegan untuk judul dan sans untuk isi, urutan menu chip
persis `Status`, `Perintah cepat`, `Stok`, `Jadwal upload`,
`ANALYS`, `Tutorial`, `Panel divisi`, `Koneksi & login`,
`Skill & aturan`, susunan kartu, tombol, dan teks label
persis template. Dilarang membuat gaya sendiri, mengganti
tema, mengacak urutan menu/section, atau menambah section
di luar template tanpa perintah eksplisit pengguna. Yang
boleh berbeda antar pengguna HANYA datanya (angka produksi,
stok, jadwal, produk baru, status koneksi/langganan, versi
skill) dan status layanan pengguna (mis. kartu NEXABOT tampil
  sebagai belum aktif sampai pengguna mengaktifkannya). Aturan ini berlaku sama pada instalasi baru,
update skill, dan reset aturan; contoh data kosong/generik
di template diganti data pengguna itu sendiri, jangan
memakai data contoh milik pembuat paket/pengguna lain.

Isi dashboard:

- Status produksi: video jadi hari ini, target/antrean,
  produk yang sedang dikerjakan, dan status langganan
  NexFlow/Nexabot (aktif sampai kapan) bila diketahui.
- Tombol perintah siap copas untuk perintah umum, misalnya
  analisa produk, buat video, dan upload terjadwal: sekali
  tap teks perintah tersalin, pengguna tinggal menempelnya
  ke chat yang sesuai.
- Stok video per kategori dan per brand (video jadi yang
  belum terupload; yang sudah di subfolder
  `SUDAH UPLOAD TIKTOK` tidak dihitung stok).
- Jadwal upload: slot berikutnya dan jadwal periode yang
  sedang berjalan (per tugas + jam, atau kuota harian).
- Produk baru terakhir yang selesai disiapkan ANALYS.
- Panduan tutorial Bagian 1-7 yang bisa diklik: tiap bagian
  membuka isi tutorial bagian itu (video tutorial dan/atau
  naskah + langkah-langkahnya) sesuai urutannya, dari
  persiapan, login, instalasi, analisa produk, pembuatan
  video, produksi massal, sampai upload TikTok.
- Panel perintah per divisi: pengguna memilih divisi (chat
  utama, NEXFLOW, NEXABOT, EDIT VIDEO,
  UPLOAD TIKTOK, ANALYS, NASKAH), mengetik perintah di
  Space, lalu mengirimnya. Perintah tercatat di dashboard
  dan Muse meneruskannya ke chat divisi terkait; statusnya
  (menunggu/diteruskan/selesai) dan riwayat perintah
  terakhir tampil di dashboard supaya bisa dipantau. Tulis
  jujur di dashboard: perintah diteruskan Muse ke divisi,
  bukan chat langsung real-time ke VM.
- Halaman Koneksi & Login di dalam Space: kartu TikTok,
  NexFlow, Nexabot (bila diaktifkan pengguna), Google Drive, dan Muse,
  masing-masing dengan status koneksi terakhirnya. Klik
  konektor membuka panel login-nya dengan tombol
  Hubungkan/Login dan Cek status. Tombol Hubungkan/Login
  meminta Muse membuka tampilan login layanan itu di
  browser VM Muse; pengguna login sendiri di halaman resmi
  layanan itu lewat kartu aman/takeover browser. Space tidak
  pernah meminta, menerima, atau menyimpan password/OTP, dan
  ditulis jujur bahwa tampilan login dibuka Muse di browser
  VM, bukan iframe langsung di dalam dashboard. Riwayat
  permintaan login tercatat dengan status
  menunggu/dibuka/selesai.
- Tombol Update Skill: menjalankan kata kunci
  `UPDATE SKILL KE VERSI TERBARU GITHUB` (aturan terbaru dari
  GitHub diterapkan, aturan custom pengguna tetap
  dipertahankan, dan Space dashboard ini sekalian
  diperbarui ke isi/fitur terbaru dalam perintah yang
  sama). Tombol Reset Aturan ke Default GitHub
  menjalankan `RESET ATURAN KE DEFAULT GITHUB` dengan
  konfirmasi dulu, dan Space dashboard sekalian
  dibuatkan/diperbarui sesuai default. Tampilkan versi skill terakhir yang
  diketahui dan status update terakhir di dashboard.

### Alur onboarding: chat utama dulu, baru Space (23 Des 2026)

Habis instal/setup, proses pertama diarahkan login TikTok
dulu di chat utama, karena login TikTok memakai QR dan QR
tidak bisa ditampilkan di dalam Space. Login QR dan semua
proses yang tidak bisa dikerjakan di Space — termasuk ambil
alih browser (takeover), kartu aman, dan login yang butuh
tampilan browser VM — dimulai dan dibereskan di chat utama
dulu. Pengguna login sendiri; password/OTP tidak pernah
lewat chat dan tidak pernah diminta Space.

Setelah login TikTok dan proses chat-utama itu beres, Muse
mengarahkan pengguna membuka Space dashboard cermin untuk
proses selanjutnya: perintah per divisi, tutorial, status
produksi, stok, jadwal upload, update skill, dan koneksi
lain yang bisa dimulai dari Space. Jangan menyuruh pengguna
bolak-balik: chat utama untuk pintu masuk dan login yang
butuh tampilan browser, Space untuk kerja hariannya. Bila
nanti ada login QR/takeover lagi, kembali sebentar ke chat
utama untuk membereskannya, lalu arahkan lagi ke Space.

Data dashboard diperbarui berkala oleh Muse pengguna
(misalnya tiap jam, dan saat ada perubahan besar seperti
produksi selesai, produk baru siap, atau upload tayang):
Muse membaca status produksi, stok Drive, jadwal upload,
dan status koneksi/langganan terbaru, lalu menyimpan
ringkasannya ke dashboard. Angka di dashboard adalah cermin
terakhir yang dilaporkan, bukan data real-time detik itu
juga; tampilkan waktu pembaruan terakhirnya. Dashboard
tidak menampilkan password, token, username sensitif, atau
data pribadi apa pun. Bila dashboard belum ada (instalasi
lama), wajib dibuatkan dalam perintah update skill atau
reset aturan yang sama — pengguna tidak perlu meminta
atau mengetik perintah terpisah — tanpa mengubah aturan
custom dan file pengguna (pada reset, aturannya kembali
ke default sesuai perintah reset itu sendiri).

### BG senja per brand, paket warna, baju matching, kompres, VO hook, kamera (24 Des 2026)

- **BG senja per brand:** tiap brand punya background sendiri,
  konsep atap rumah + outdoor suasana senja, disimpan di folder
  database BG di Drive pengguna (mis. `BAHAN VIDEO/BG`) dan
  dipetakan brand -> BG di catatan pemetaan. Produksi brand
  itu wajib memakai BG-nya sendiri sebagai image 5, tidak
  pinjam BG brand lain. Brand baru masuk: ANALYS/produksi
  langsung membuatkan BG senja baru khusus brand itu,
  memasukkannya ke database BG, dan mencatat pemetaannya
  tanpa menunggu disuruh. BG kamar dan BG terang bukan senja
  tidak dipakai sebagai BG brand. Di prompt, BG dibuat
  terasa hidup: awan bergerak pelan, burung terbang
  sesekali, daun/tanaman bergoyang kena angin sore, cahaya
  senja berubah halus — halus dan realistis, warna tetap
  balance, produk tetap fokus. QC background mengikuti BG
  brand itu; BG brand lain = QC gagal.
- **Produk paket:** produk 1 harga dapat 2/3/4 pcs wajib
  menunjukkan varian warnanya di video — semua warna dalam
  paket ditampilkan/dibentangkan, bukan satu warna saja,
  supaya pembeli tahu isi paketnya.
- **Baju awal karakter:** pakaian karakter di awal video
  tidak harus selalu hitam; sesuaikan warna/gayanya dengan
  produk yang dipromosikan supaya matching dan enak dilihat.
- **Kompres hasil edit (EDIT VIDEO):** video final 15 detik
  1080x1920 target 5-15 MB tanpa mengurangi kualitas visual
  berarti. Setting teruji: H.264 preset medium, CRF 23,
  maxrate 8M, bufsize 16M, audio AAC 160k, faststart.
  Encode tanpa batas bitrate (CRF rendah saja) membuat file
  ratusan MB dan dilarang. Sebelum upload Drive wajib cek
  ukuran file; di atas 20 MB encode ulang dulu, jangan
  upload. Durasi, resolusi, dan kualitas visual hasil
  kompres diverifikasi sebelum mengganti/mengupload file.
- **VO 5 per produk, hook beda-beda (NASKAH):** tiap produk
  dibuatkan 5 VO dengan hook/jenis naskah berbeda-beda
  (mis. 1 hook "baru nemu", 2 perbandingan harga, 3
  masalah-solusi, 4 padu outfit, 5 urgensi promo), durasi
  15 detik dipaskan tempo, bukan dipotong. VO diputar
  bergantian antarvideo tanpa pengulangan berurutan.
- **Prompt video default:** konsep OOTD tetap menjadi
  default — gerakan cepat dan dinamis, transisi smooth dan
  natural (tanpa lompatan kasar/morphing aneh), kamera
  tidak statis: bergerak halus mengikuti aksi dengan
  variasi angle seperlunya, tapi tidak muter-muter
  berlebihan sampai mengganggu produk.

### Prompt universal ASMR verbatim, QC transisi, backsound bawaan, multi akun TikTok (25 Des 2026)

Bagian ini menggantikan gaya prompt default sebelumnya dan
memperbarui aturan backsound serta upload multi akun.

- **Prompt universal ASMR dipakai verbatim copy-paste:**
  teks prompt di bawah ini adalah prompt default yang
  dikunci. Salin persis apa adanya setiap generate —
  jangan diparafrase, jangan diterjemahkan, jangan
  ditambah/dikurangi/diubah-ubah. Yang diganti hanya gambar
  referensinya (karakter, produk, background brand itu).

```text
PROMPT UNIVERSAL TIKTOK AFFILIATE – ASMR VLOG

Buat video TikTok affiliate bergaya vlog ASMR, fotorealistis, vertikal 9:16, durasi tepat 16 detik.

Gunakan karakter, produk, dan gambar background yang diunggah sebagai referensi utama. Pertahankan identitas karakter, detail produk, dan suasana lokasi asli.

ATURAN UTAMA: Semua gerakan harus cepat, aktif, natural, dan tidak monoton. Hindari adegan yang terlalu lama, gerakan lambat, atau model yang hanya diam di depan kamera.

ADEGAN 1 – MASUK MEMBAWA PRODUK (0–3 DETIK)

Awali dengan kamera yang sudah merekam background. Model masuk dari samping frame dengan ekspresi senang dan antusias, sambil melakukan sedikit gerakan ceria. Model membawa produk yang masih berada di dalam plastik kemasan menggunakan kedua tangan. Perlihatkan produk ke kamera.

ADEGAN 2 – UNBOXING DAN DETAIL (3–8 DETIK)

Model membuka plastik kemasan dengan gerakan cepat dan natural, mengeluarkan produk sepenuhnya, kemudian membuang plastik kosong ke belakang hingga keluar frame.

Tunjukkan produk secara utuh. Dekatkan produk ke kamera untuk memperlihatkan detail, tekstur, warna, bentuk, dan bagian penting lainnya.

ADEGAN 3 – MAGIC TRANSITION (8–10 DETIK)

Model tetap berada di depan kamera. Jangan keluar frame.

Gunakan transisi ala sulap yang cepat dan kreatif. Model bisa mengangkat produk hingga menutupi lensa kamera, mengibaskan produk ke arah kamera, atau melakukan gerakan tangan cepat.

Saat transisi selesai, model sudah menggunakan atau mengenakan produk sesuai fungsinya. Gunakan jump cut yang bersih dan efek transisi yang realistis. Jangan membuat perubahan produk terlihat meleleh atau mengalami distorsi.

ADEGAN 4 – DEMONSTRASI PRODUK (10–14 DETIK)

Model memperagakan produk secara natural dan ekspresif. Sesuaikan gerakan dengan jenis produk. Tampilkan detail penggunaan, merapikan produk, menyentuh bagian penting, atau mencoba produk.

Gunakan beberapa sudut kamera untuk memperlihatkan produk dari berbagai sisi.

ADEGAN 5 – CTA (14–16 DETIK)

Model melihat kamera, tersenyum, lalu mengangkat tangan kanan dan menunjuk menggunakan jari telunjuk ke arah bawah kiri layar menuju posisi keranjang kuning TikTok. Pertahankan gerakan sampai akhir.

KAMERA DAN PERGERAKAN – WAJIB DINAMIS

Kamera tidak boleh monoton, diam, atau menggunakan satu sudut sepanjang video.

Gunakan kombinasi:

Wide shot untuk memperlihatkan gerakan model.

Medium shot untuk aktivitas utama.

Close-up dan extreme close-up untuk detail produk.

Top angle saat membuka kemasan.

Side angle saat demonstrasi.

Tracking shot mengikuti gerakan model.

Handheld vlog dengan gerakan kamera natural.

Dynamic zoom-in dan zoom-out.

Whip pan dan perpindahan angle cepat.

Perubahan framing mengikuti gerakan tangan dan tubuh.

Lakukan pergantian angle setiap satu hingga dua detik jika sesuai dengan aktivitas. Gunakan cut yang tegas, cepat, dan sinkron dengan gerakan. Hindari transisi berlebihan yang justru mengganggu tampilan produk.

KECEPATAN GERAKAN

Semua aktivitas harus terasa cepat dan energik seperti konten affiliate profesional.

Gerakan tangan cepat dan responsif.

Unboxing tidak bertele-tele.

Perpindahan posisi tubuh natural dan spontan.

Transisi antaradegan cepat dan mulus.

Tidak menggunakan slow motion.

Tidak ada jeda kosong yang tidak diperlukan.

AUDIO – ASMR DAN SOUND EFFECT

WAJIB TANPA DIALOG, VOICE OVER, NARASI, BISIKAN, GUMAMAN, ATAU SUARA MANUSIA BERBICARA.

Mulut karakter tetap tertutup secara natural. Tidak ada gerakan bibir seperti sedang berbicara.

Gunakan suara ASMR dan efek suara yang sesuai dengan aktivitas:

Suara plastik diremas dan dibuka.

Suara produk dikeluarkan dari kemasan.

Suara gesekan dan sentuhan material.

Suara langkah kaki dan pergerakan tubuh.

Efek swoosh saat perpindahan kamera.

Efek whoosh atau pop saat magic transition.

Efek suara kecil saat produk diperlihatkan.

Suara ambience lingkungan sesuai lokasi.

Efek suara boleh digunakan secara kreatif, tetapi harus sinkron dengan gerakan visual. Jangan menggunakan efek suara secara berlebihan.

Tidak perlu musik atau lagu. Prioritaskan ASMR, sound effect, dan ambience lingkungan. VO akan ditambahkan sendiri saat editing.

BACKGROUND HIDUP DAN NATURAL

Background harus terlihat hidup, bukan seperti foto mati atau gambar tempelan.

Analisis gambar background yang diunggah, kemudian gerakkan elemen lingkungan yang memang sesuai dengan kondisi lokasi tersebut.

Contohnya:

Langit dan awan bergerak perlahan secara natural.

Daun dan ranting bergoyang tertiup angin.

Rumput atau tanaman bergerak mengikuti angin.

Burung sesekali terbang melintasi langit jika sesuai dengan lingkungan.

Tirai atau kain bergerak lembut jika ada.

Cahaya matahari dan bayangan berubah secara halus.

Elemen lingkungan lain bergerak sesuai kondisi dan suasana lokasi.

Jangan menambahkan elemen yang tidak sesuai dengan gambar referensi. Gerakan background harus terlihat realistis, tidak berlebihan, dan tidak mengalihkan perhatian dari produk.

PENCAHAYAAN DAN PENYATUAN KARAKTER DENGAN BACKGROUND

Karakter harus benar-benar terlihat menyatu dengan lingkungan, bukan seperti hasil tempelan atau green screen.

Sesuaikan:

Temperatur warna karakter dengan lingkungan.

Intensitas cahaya pada wajah dan tubuh.

Arah datangnya cahaya dengan sumber cahaya background.

Bayangan karakter dengan arah pencahayaan lokasi.

Pantulan cahaya lingkungan pada pakaian dan produk.

Kontras, saturasi, exposure, dan white balance agar konsisten.

Pastikan warna kulit, pakaian, dan produk terlihat natural sesuai kondisi pencahayaan lokasi.

Tambahkan bayangan kontak pada kaki dan area yang menyentuh permukaan. Gunakan pencahayaan ambient dan pantulan cahaya lingkungan agar karakter menyatu secara realistis.

Jangan membuat karakter terlalu terang, terlalu gelap, terlalu tajam, atau memiliki warna yang berbeda dari background.

KONSISTENSI DAN KUALITAS

Pertahankan wajah, identitas, rambut, bentuk tubuh, dan penampilan karakter dari referensi.

Produk yang diperlihatkan harus identik dengan produk yang digunakan atau dikenakan. Jangan mengubah desain, warna, logo, bentuk, tekstur, maupun detail produk.

Gerakan tangan harus realistis, tanpa jari tambahan, distorsi, atau perubahan bentuk tubuh.

Tanpa subtitle, teks tambahan, logo buatan, atau watermark.

PRIORITAS AKHIR:
Video harus terasa seperti konten vlog affiliate sungguhan dengan gerakan cepat, banyak angle kamera, transisi kreatif, ASMR yang detail, background yang hidup, dan karakter yang menyatu secara natural dengan lingkungan.

Tidak boleh ada satu pun dialog atau suara manusia berbicara. Sisakan VO sepenuhnya untuk ditambahkan sendiri saat editing.
```

- **QC transisi dan anomali (wajib sebelum download/edit):**
  cek transisi pas penggunaan/pemakaian produknya harus
  benar dan halus — produk yang sama persis, tidak morph,
  tidak meleleh, tidak berubah bentuk/warna/desain, tidak
  ada anomali (jari/tangan tambahan, distorsi wajah, barang
  tiba-tiba aneh/berubah sendiri). Kalau video banyak
  cacat/anomali, jangan dimasukkan ke EDIT VIDEO/Drive —
  skip dan generate ulang. Rambut/wajah karakter harus
  persis referensi KARAKTER; kalau tidak mirip, skip jangan
  dimasukkan.
- **Download wajib bersih:** sesudah QC lolos, wajib klik
  **REMOVE WATERMARK** dulu dan tunggu sampai label/status
  **Clean** muncul, baru download versi bersihnya. Dilarang
  download versi ber-watermark untuk diteruskan ke EDIT
  VIDEO/Drive. Cek hasil download benar-benar bersih sebelum
  serah terima.
- **Backsound bawaan video saja:** backsound yang dipakai
  adalah backsound bawaan hasil generate video itu sendiri,
  bukan ditambahkan sendiri saat editing. Editing tidak
  menambah musik latar sendiri; cukup kecilkan backsound
  bawaan supaya pelan di bawah VO. VO dari Drive paling
  jelas/dominan. Kalau video punya VO/dialog bawaan, audio
  bawaan di-mute total dan final hanya VO Drive.
- **Multi akun TikTok:** pengguna bisa punya beberapa akun
  TikTok, dan tiap akun dibuatkan chat khusus sendiri
  dengan nama `TIKTOK- <nama akun>`. Akun yang belum login:
  chat-nya dibuat kosong dulu (mis. `TIKTOK- akun 2`) untuk
  tempat pengguna login sendiri. Sesudah login berhasil,
  nama chat otomatis diganti sesuai nama akun yang login.
  Akun yang sudah login jangan pernah di-logout oleh Muse.
- **Folder Drive satu stok, ditandai fokus akun:** folder
  tidak dibagi per akun. Tetap satu stok bersama:
  kategori → brand → produk → pasangan video+thumbnail.
  Tiap kategori/fokus produk ditandai masuk akun mana,
  tergantung produk pengguna sendiri (contoh saja: akun 1
  fokus fashion cowok, akun 2 baju anak, akun 3 fashion
  cewek — contoh, bukan patokan; ikuti produk pengguna).
- **ANALYS otomatis tahu akun tujuan:** saat produk di-input
  ke ANALYS, ANALYS menentukan kategori/fokusnya dan
  otomatis tahu produk itu untuk akun TikTok mana, lalu
  melaporkannya ke divisi produksi dan ke chat
  `TIKTOK- <nama akun>` tujuan itu supaya masuk antrean
  upload akun tersebut.
- **Upload tiap akun sendiri-sendiri:** tiap chat akun
  TikTok tahu tugasnya — antrean dan jadwal upload sendiri
  dari stok kategorinya, tidak tabrakan antar akun, dan
  video yang sama tidak dobel terupload ke akun lain
  (video yang sudah dijadwalkan/live dicatat akunnya;
  sesudah live pasangan video+thumbnail pindah ke
  `SUDAH UPLOAD TIKTOK`). Aturan upload lain tetap: realtime
  berjarak bukan Schedule, berurutan tidak mengulang brand/
  VO/motif yang sama di akun yang sama.

## PEMBARUAN ATURAN GAMBAR UMUM (1 Jan 2027)

Bagian ini aturan terbaru dan menggantikan aturan lama yang bertentangan (background berbeda per brand, referensi 1 karakter + 4 produk, link produk 1–5, thumbnail frame video).

### QC gambar sebelum disimpan/di-upload

Cek ulang semua gambar konsep/referensi SEBELUM masuk penyimpanan. Produk harus persis foto asli (warna, model, detail saku, lipit, motif, kancing, bordir), karakter konsisten dengan referensi pengguna, background konsisten, pose sesuai konsep. Yang tidak sesuai jangan disimpan dulu — generate ulang.

### Konsep 3 foto per produk/warna

(1) karakter memegang produk dalam plastik/kemasan, (2) karakter memegang produk dengan 2 tangan terbentang di bahu depan badan, produk terlihat utuh, (3) karakter memakai produk saja. Karakter dan background mengikuti referensi pengguna sendiri, konsisten di ketiga foto. Foto lama yang diganti boleh di-trash; thumbnail pasangan video dan file data jangan dihapus.

### Thumbnail/cover

Pakai foto konsep ke-2 (pegang produk 2 tangan terbentang), bukan frame video. Wajah jelas, produk utuh, tanpa teks/overlay.

### Foto produk dan referensi generate

Foto produk referensi: 3 foto per warna, tanpa wajah, produk utuh jelas, tidak terlipat/flatlay yang menyembunyikan detail. Referensi generate: 1 karakter + 3 foto produk + 1 background = 5 referensi. Rotasi gambar referensi produk dari folder yang sama, termasuk kolase yang detailnya terbaca; jangan itu-itu terus.

### Background konsisten

Satu konsep background yang sama untuk semua produk pengguna (mis. dinding roster putih + tanaman + vas), konsisten di foto konsep dan video.

### Ringkasan workflow umum lain

Generate diprioritaskan ke jalur paling akurat (gerakan, produk, voice) yang paketnya aktif; dress dan produk baru difokuskan ke jalur terbaik. Jalur pendukung boleh 720 lalu upscale 1080 saat edit dengan QC ketat. Prompt default copy-paste persis, hanya harga hook disesuaikan di atas harga asli; jangan mengarang harga. Upload realtime bukan Schedule, link produk maksimal 2 dari 1 toko yang sama dan semua video wajib ada link — showcase kosong, rotasi dulu ke produk lain yang ada linknya dan beri tahu pengguna. Label AI tidak diaktifkan. Kerja cepat, antrean penuh, paralel, anti-dobel, laporan ringkas. Login/QR/OTP dan bayar/top-up selalu pengguna.

## PEMBARUAN EDIT DIALOG (2 Jan 2027)

### Potong dialog tidak jelas/berulang secara default

Kalau dialog/VO bawaan ada kata/frasa berulang atau potongan tidak jelas di tengah, edit secara default: transkrip audio dengan whisper lokal sampai timestamp per kata, potong persis rentang cacatnya memakai auto-editor (binary resmi WyattBlue/auto-editor, CLI ringan tanpa GPU) dengan `--when-inactive nil --cut-out AWALs,AKHIRs`, lalu transkrip ulang hasil edit untuk verifikasi hook-review-CTA utuh sebelum disimpan/upload. Tujuannya 1 video rapi tanpa cacat voice, tanpa membuang video yang visualnya sudah bagus.

### Nama file tetap nama produk

Hasil edit final memakai nama produk seperti biasa; pasangan video+thumbnail nama sama dan nomor lanjut setelah cek kosong. Jangan pakai embel-embel nama alat/metode edit di nama file final.

### Batas metode potong

CTA hilang/garbled total atau dialog rusak menyeluruh tidak cukup dipotong: pakai VO donor dari video produk serupa yang voicenya sempurna, atau VO cadangan pengguna. Aturan edit lain tetap berlaku.

## Prompt default umum wanita & laki-laki (aturan 2027-01-02.2, 2 Jan 2027)

Perintah **UPDATE SKILL KE VERSI TERBARU GITHUB** otomatis menerapkan prompt default terbaru di bawah ini menggantikan prompt lama, tanpa user perlu menempel manual; berlaku juga untuk instalasi baru dan reset.

### Produk WANITA

- Opening: memakai produk seperti gambar ke-2 sambil memegang plastik berisi produk seperti gambar ke-2.
- Hook: "bukan 200, bukan 100 (sebut jenis produk, ini lagi promo), coba cek di kiri bawah" — angka tanpa kata "ribu", di atas harga asli; copy-paste persis, hanya angka hook + jenis produk disesuaikan.
- Buka plastik, jelaskan detail bahan/model/ukuran/fungsi tanpa super/overclaim, bahasa sehari-hari seperti ngobrol sama teman (tidak baku/kaku), tunjukkan detail produk yang dipakai.
- CTA akhir "cek di keranjang kiri bawah" tepat di akhir; tanpa gambar/tulisan/icon, tampilan bersih, tanpa transisi tambahan.
- Multi-warna: pakai + pegang dijembreng warna utama di pertengahan badan; warna lain rapi di bangku, jangan menumpuk.

### Produk LAKI-LAKI

- Produk plastik bening bukan box; tampilkan produk, keluar frame, jump-cut masuk memakai produk, pose, tutup menunjuk bawah-kiri.
- Tanpa keranjang kuning/teks, tanpa VO/dialog bawaan; warna balance realistis, kamera stabil; karakter dari foto referensi tidak dideskripsikan.

### QC, fokus, settingan harian

- QC: yang aneh/anomali jangan diambil, ambil yang mulus saja. Fokus upload produk belum pernah posting. Contoh settingan harian generik: brand laku wajib + produk baru rotasi kategori.

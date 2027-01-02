# Auto Konten TikTok by Abisyah

Paket skill Muse untuk alur kerja produksi video produk TikTok
secara umum, untuk produk apa pun yang dipakai pengguna
(fashion, skincare, makanan, elektronik, dan lain-lain),
secara paralel
per divisi: produksi generate video, editing, upload TikTok,
dan analisa produk.

Setelah skill ini terinstal, Muse pengguna akan:

1. Membuat struktur folder kerja lokal dan folder awalan di
   Google Drive, cukup `BAHAN VIDEO` -> `VO`. Folder kategori,
   merek, dan produk tidak dibuat di awal; nanti AI membuat
   folder sesuai produk yang pengguna input via link, lalu
   subfolder lainnya.
2. Membuat chat per divisi (ANALYS, NEXABOT, NEXFLOW,
   EDIT VIDEO, UPLOAD TIKTOK, NASKAH) dan memberi tiap chat tugasnya.
3. Memetakan semua pekerjaan: analisa produk, produksi,
   QC, editing, simpan Drive, upload TikTok realtime.
   Analisa produk di ANALYS wajib cepat, jangan lama-lama:
   dikerjakan secepatnya, paralel bila bisa, langsung ambil
   foto, buat folder, simpan gambar, lalu lapor — tidak
   menunggu berlarut.
4. Full instal langsung tanpa banyak tanya: default
   produksi NexFlow saja + VO laki-laki langsung dipakai.
   Tambah Nexabot / ganti VO perempuan hanya bila kamu
   minta sendiri nanti.
5. Meminta pengguna menghubungkan/login akun yang dibutuhkan:
   Google Drive, NexFlow, TikTok Studio (Nexabot hanya bila
   kamu nanti minta mengaktifkannya).
   Pengguna tidak perlu punya database VO: setiap produk baru
   dari link di ANALYS otomatis dibuatkan 5 VO berbeda sesuai
   produknya (15 detik, 40-45 kata tempo cepat).
6. Menginstal motlab untuk kebutuhan editing.
7. Membuat jadwal auto backup data ke Google Drive pengguna
   setiap hari jam 06.00 pagi waktu pengguna: dokumen
   kerja/MD tiap divisi + file master diupdate otomatis ke
   file yang sama di Drive, tanpa duplikat.
8. Menunggu perintah pengguna sebelum render/upload/posting.
9. Produksi berjalan putaran per 5 antarproduk (semua produk
   baru kebagian dulu), tiap video jadi langsung QC, Remove
   Watermark, download, dan diserahkan ke EDIT VIDEO satu-satu
   tanpa menunggu batch. Atas perintah pengguna, produksi bisa
   jalan terus sampai langganan habis, lalu berhenti — Muse
   tidak pernah memperpanjang/membayar sendiri. Folder Drive
   dicek berkala dan dikoordinasikan dengan ANALYS, produk
   baru yang siap langsung masuk antrean prioritas.
10. Membuat dashboard cermin sebagai Space Muse di akun
    pengguna (di dalam Muse saja, bukan web luar): status
    produksi, tombol perintah siap copas, stok per
    kategori/brand, jadwal upload, produk baru, tutorial
    Bagian 1-7 yang bisa diklik, panel perintah per divisi
    (ketik di Space, Muse meneruskan ke chat divisi,
    statusnya dipantau di dashboard), halaman Koneksi &
    Login (TikTok/NexFlow/Nexabot/Drive/Muse, tombol
    Hubungkan/Login meminta Muse membuka login di browser
    VM, pengguna login sendiri, Space tidak pernah meminta
    password), dan tombol Update Skill / Reset ke Default
    GitHub. Tampilan dan isi dashboard sama persis di semua
    akun: dipasang apa adanya dari paket Space master
    `skills/produksi-video-tiktok/assets/dashboard-master/`
    (spesifikasi terkunci, video + naskah tutorial Bagian 1-7
    ikut paket; tema navy-ungu-emas, urutan menu, susunan
    kartu, dan label terkunci, tidak digambar ulang dan tidak
    disesuaikan ke pipeline lain; yang beda hanya data kamu). Data
    dashboard diperbarui berkala oleh Muse pengguna.
11. Alur onboarding: habis instal, proses pertama login
    TikTok dulu di chat utama karena QR tidak bisa
    ditampilkan di Space. Login QR dan semua yang tidak
    bisa diproses di Space, termasuk ambil alih browser,
    dibereskan di chat utama dulu; setelah beres, pengguna
    diarahkan membuka Space dashboard untuk proses
    selanjutnya (perintah divisi, tutorial, status, stok,
    jadwal, update skill, koneksi lain).
12. Upload bisa per tugas + jam, atau opsi kuota harian:
    pengguna memberi kuota/hari + durasi, Muse mengatur jam
    dan pembagian semua brand kebagian, tetap realtime
    satu-satu berjarak (bukan Schedule TikTok). Sesudah
    tayang terverifikasi, video + thumbnail dipindah ke
    subfolder `SUDAH UPLOAD TIKTOK`.

Ada aturan baru dari pembuat paket? Cukup kirim sekali
`UPDATE SKILL KE VERSI TERBARU GITHUB` (atau "update skill")
ke Muse kamu, langsung jadi semua: aturan terbaru
diterapkan, aturan custom kamu tetap dipertahankan, dan
chat per divisi dan chat khusus per akun TikTok
(`TIKTOK- <nama akun>`) dicek dan dibuatkan kalau belum
ada — update tetap jalan walau versi terlihat sama,
tidak berhenti di jawaban "belum ada update baru" — dan
Space dashboard cermin sekalian dibuatkan kalau belum ada
atau diperbarui kalau sudah ada, dipasang apa adanya dari
paket Space master dengan tampilan dan isi sama persis seperti master (status
produksi, tombol
perintah siap copas, stok, jadwal upload, produk baru,
tutorial Bagian 1-7 yang bisa diklik, panel perintah per
divisi, halaman Koneksi & Login, tombol Update
Skill/Reset). Kamu tidak perlu mengetik perintah lain.

**Space di semua perangkat:** dashboard Space itu bagian
dari akun Muse kamu, bukan nempel di satu HP/laptop.
Sekali terinstal, Space + chat divisi muncul di semua
perangkat yang login akun Muse yang sama (HP, web,
desktop). Ganti/beli perangkat baru? Login akun yang sama,
semuanya sudah ada, tidak perlu instal ulang. Kalau Space
belum muncul atau tampilannya beda di perangkat baru, kirim
sekali `UPDATE SKILL KE VERSI TERBARU GITHUB`, langsung
diperbaiki full tanpa banyak tanya.

Aturan berantakan karena terlalu banyak diubah? Cukup
kirim sekali kata kunci `RESET ATURAN KE DEFAULT GITHUB`
ke Muse kamu: aturan kembali ke settingan awal GitHub,
Space dashboard sekalian dibuatkan/diperbarui dari paket
Space master sesuai default, login dan file tetap aman.

Pengguna cukup menghubungkan/login akunnya sendiri dan memberi
perintah. Tidak ada akun, password, atau data pribadi pembuat
paket ini di dalam repo.

## Cara instal (untuk pengguna Muse)

Kirim pesan ini ke Muse kamu, ganti `<URL-REPO>` dengan URL
repo GitHub ini:

```text
Instal skill dari GitHub ini: <URL-REPO>
Clone repo-nya, salin folder skills/produksi-video-tiktok ke
~/workspace/custom-skills/produksi-video-tiktok, baca SKILL.md-nya,
lalu jalankan setup-nya sampai selesai: buat folder kerja, buat
chat per divisi dan petakan tugasnya, pandu aku menghubungkan
Google Drive, login NexFlow, Nexabot, dan TikTok Studio, instal
motlab, buatkan dashboard cermin sebagai Space Muse di
akunku, lalu laporkan kesiapan dan tunggu perintahku sebelum
render atau upload apa pun.
```

## Isi repo

- `skills/produksi-video-tiktok/SKILL.md` — instruksi utama skill
  yang dibaca Muse.
- `skills/produksi-video-tiktok/skill.yaml` — metadata skill.
- `skills/produksi-video-tiktok/references/kerangka-kerja.md` —
  kerangka kerja lengkap: aturan, resep produksi, prompt, QC,
  editing, upload, template instruksi tiap divisi.
- `skills/produksi-video-tiktok/references/template-dashboard-space.md` —
  template master UI dashboard cermin (Space Muse): token
  warna/font, urutan menu, susunan kartu, label, dan contoh
  data kosong yang wajib dipakai apa adanya di semua akun.
- `skills/produksi-video-tiktok/assets/dashboard-master/` —
  paket Space master dashboard cermin: aturan pasang apa adanya
  (`README-PAKET.md`) dan video tutorial Bagian 1-7 versi ringan
  540x960 + naskahnya (`tutorial/`), dipasang persis seperti
  master, yang diganti hanya data pengguna.
- `scripts/setup-lokal.sh` — membuat folder kerja lokal di VM
  Muse pengguna.

## Aturan keamanan paket

- Jangan pernah memasukkan password, token, atau API key ke repo
  atau chat. Login dilakukan pengguna sendiri lewat browser/
  kartu aman Muse.
- Muse tidak membayar, top-up, membeli kredit, atau klik
  Booster berbayar tanpa izin eksplisit pengguna.
- Muse tidak upload/posting ke TikTok sebelum pengguna memberi
  tugas dan jam upload, atau kuota harian + durasi untuk opsi
  upload otomatis. Upload realtime satu-satu berjarak, bukan Schedule.

## Aturan terbaru (24 Des 2026)

- **BG senja per brand:** tiap brand punya background sendiri
  konsep atap rumah + outdoor suasana senja, tersimpan di
  database BG Drive kamu dan dipetakan per brand. Brand baru
  langsung dibuatkan BG-nya. BG-nya dibuat hidup: awan
  bergerak, burung sesekali, daun bergoyang angin sore.
- **Produk paket 2/3/4 pcs** videonya wajib menunjukkan
  varian warnanya, bukan satu warna saja.
- **Baju awal karakter** tidak selalu hitam, disesuaikan
  matching dengan produknya.
- **Hasil edit dikompres** target 5-15 MB per video 15 detik
  1080x1920 tanpa mengurangi kualitas; di atas 20 MB
  di-encode ulang sebelum upload, jadi Drive tidak cepat penuh.
- **VO 5 per produk** dengan hook beda-beda, diputar
  bergantian tanpa pengulangan berurutan.
- **Prompt video default OOTD:** gerakan cepat, transisi
  smooth, kamera tidak statis tapi tidak muter-muter.

- **Prompt universal ASMR verbatim:** prompt default
  affiliate vlog ASMR (fotorealistis, vertikal 9:16, tepat
  16 detik, tanpa dialog/VO bawaan) dipakai copy-paste
  persis apa adanya, jangan diubah-ubah/diparafrase/
  diterjemahkan. Teks lengkapnya ada di skill/kerangka
  kerja. Kamera dinamis banyak angle, tiap video angle-nya
  beda-beda, gerakan cepat, transisi smooth, tapi kamera
  tidak muter-muter sampai pusing.
- **QC transisi/anomali:** transisi pas pemakaian produk
  harus benar dan halus, tanpa morph/anomali. Video yang
  banyak cacat/anomali jangan dimasukkan ke edit/Drive —
  skip, generate ulang.
- **Download wajib REMOVE WATERMARK dulu:** tunggu label
  **Clean** muncul, baru download versi bersihnya.
- **Backsound bawaan video saja,** pelan di bawah VO;
  editing tidak menambah musik latar sendiri. VO tetap
  paling jelas.
- **Multi akun TikTok:** tiap akun punya chat khusus
  `TIKTOK- <nama akun>`; akun belum login chat-nya kosong
  dulu, sesudah login nama chat otomatis diganti sesuai
  akunnya, dan akun yang sudah login tidak di-logout.
  Folder Drive tetap satu stok kategori → brand → produk,
  ditandai fokus akunnya tergantung produkmu. ANALYS
  otomatis tahu produk yang di-input masuk akun mana dan
  melapor ke produksi + chat akun itu. Tiap akun upload
  antrean/jadwalnya sendiri, tidak tabrakan dan tidak
  dobel video antar akun.

## Aturan terbaru (1 Jan 2027) — aturan gambar umum

Bagian ini adalah aturan terbaru dan menggantikan aturan lama yang bertentangan (mis. background berbeda per brand, referensi 1 karakter + 4 produk, dan link produk 1–5).

- **QC gambar sebelum disimpan/di-upload:** cek ulang semua gambar konsep/referensi SEBELUM masuk penyimpanan. Produk harus persis foto asli (warna, model, detail saku, lipit, motif, kancing, bordir), karakter konsisten dengan referensi pengguna, background konsisten, pose sesuai konsep. Yang tidak sesuai jangan disimpan dulu — generate ulang.
- **Konsep 3 foto per produk/warna:** (1) karakter memegang produk dalam plastik/kemasan, (2) karakter memegang produk dengan 2 tangan terbentang di bahu depan badan, produk terlihat utuh, (3) karakter memakai produk saja. Karakter dan background mengikuti referensi pengguna sendiri, konsisten di ketiga foto. Foto lama yang diganti boleh di-trash; thumbnail pasangan video dan file data jangan dihapus.
- **Thumbnail/cover:** pakai foto konsep ke-2 (pegang produk 2 tangan terbentang), bukan frame video. Wajah jelas, produk utuh, tanpa teks/overlay.
- **Foto produk referensi:** 3 foto per warna, tanpa wajah, produk utuh jelas, tidak terlipat/flatlay yang menyembunyikan detail.
- **Referensi generate:** 1 karakter + 3 foto produk + 1 background = 5 referensi. Rotasi gambar referensi produk dari folder yang sama, termasuk kolase yang detailnya terbaca; jangan itu-itu terus.
- **Background konsisten:** satu konsep background yang sama untuk semua produk pengguna (mis. dinding roster putih + tanaman + vas), konsisten di foto konsep dan video.
- **Workflow umum:** generate diprioritaskan ke jalur paling akurat (gerakan, produk, voice) yang paketnya aktif; dress dan produk baru difokuskan ke jalur terbaik. Jalur pendukung boleh 720 lalu upscale 1080 saat edit dengan QC ketat. Prompt default copy-paste persis, hanya harga hook disesuaikan di atas harga asli; jangan mengarang harga. Upload realtime bukan Schedule, link produk maksimal 2 dari 1 toko yang sama dan semua video wajib ada link — showcase kosong, rotasi dulu ke produk lain yang ada linknya dan beri tahu pengguna. Label AI tidak diaktifkan. Kerja cepat, antrean penuh, paralel, anti-dobel, laporan ringkas. Login/QR/OTP dan bayar/top-up selalu pengguna.

## Aturan terbaru (2 Jan 2027) — edit dialog tidak jelas/berulang

- **Default edit dialog cacat:** kalau dialog/VO bawaan ada kata/frasa berulang atau potongan tidak jelas di tengah, jangan dibuang dan jangan dibiarkan. Transkrip dulu audio dengan whisper lokal sampai dapat timestamp per kata, potong persis rentang kata/frasa cacatnya memakai auto-editor (binary resmi WyattBlue/auto-editor, CLI ringan tanpa GPU) dengan `--when-inactive nil --cut-out AWALs,AKHIRs`, lalu transkrip ulang hasil edit untuk verifikasi hook-review-CTA utuh sebelum disimpan/upload.
- **Nama file tetap nama produk:** hasil edit final memakai nama produk seperti biasa (pasangan video+thumbnail nama sama, nomor lanjut setelah cek kosong). Jangan pakai embel-embel nama alat/metode edit di nama file final.
- **Batas metode potong:** kalau CTA hilang/garbled total atau dialog rusak menyeluruh, memotong saja tidak cukup — pakai VO donor dari video produk serupa yang voicenya sempurna, atau VO cadangan pengguna. Kata terlarang/overclaim di dialog tetap ditangani sesuai aturan pengguna (mis. di-mute kata itu saja).

## Aturan terbaru (2 Jan 2027) — prompt default wanita & laki-laki

Bagian ini adalah aturan umum versi 2027-01-02.2 dan menggantikan aturan/prompt lama yang bertentangan. Perintah **UPDATE SKILL KE VERSI TERBARU GITHUB** otomatis menerapkan prompt default terbaru di bawah ini (wanita & laki-laki) menggantikan prompt lama, tanpa user perlu menempel manual. Ini juga berlaku untuk instalasi baru dan reset.

### Prompt default produk WANITA

- **Opening:** karakter memakai produk seperti gambar ke-2 sambil memegang plastik berisi produk seperti gambar ke-2.
- **Hook:** "bukan 200, bukan 100 (sebut jenis produk, ini lagi promo), coba cek di kiri bawah" — angka hook tanpa kata "ribu", di atas harga asli; hanya angka hook dan jenis produk yang disesuaikan.
- Buka plastiknya, lalu jelaskan detail bahan/model/ukuran/fungsi produk apa adanya, tanpa super/overclaim.
- Bahasa sehari-hari seperti ngobrol sama teman, tidak baku/kaku.
- Tunjukkan detail produk yang dipakai.
- **CTA akhir:** "cek di keranjang kiri bawah" tepat di akhir video.
- Tanpa gambar/tulisan/icon tambahan, tampilan bersih, tanpa transisi tambahan.
- Prompt ini copy-paste persis; hanya angka hook + jenis produk disesuaikan.
- **Multi-warna:** pakai + pegang dijembreng warna utama di pertengahan badan; warna lain ditata rapi di bangku, jangan menumpuk.

### Prompt default produk LAKI-LAKI

- Produk dalam plastik bening, bukan box; tampilkan produknya.
- Karakter keluar frame, lalu jump-cut masuk memakai produk, berpose, dan menutup dengan menunjuk ke bawah-kiri.
- Tanpa keranjang kuning/teks, tanpa VO/dialog bawaan.
- Warna balance dan realistis, kamera stabil.
- Karakter dari foto referensi, tidak dideskripsikan.

### QC, fokus upload, dan settingan harian

- **QC:** hasil yang aneh/anomali jangan diambil; ambil yang mulus saja.
- **Fokus upload:** prioritaskan produk yang belum pernah posting.
- **Contoh settingan harian (generik):** brand yang laku wajib masuk; produk baru dirotasi antar kategori.

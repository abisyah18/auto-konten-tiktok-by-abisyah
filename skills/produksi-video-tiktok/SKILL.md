# Produksi Video TikTok per Divisi

Versi aturan: 2027-01-02.2 (prompt default wanita & laki-laki; UPDATE SKILL otomatis menerapkan prompt default terbaru tanpa tempel manual; sebelumnya 2027-01-02.1 (edit dialog tidak jelas/berulang default auto-editor + nama file tetap nama produk; sebelumnya 2027-01-01.1 aturan gambar umum)

Baca `references/kerangka-kerja.md` di folder skill ini secara
penuh sebelum setup atau produksi pertama. File itu sumber aturan
lengkapnya. Skill ini ringkasan eksekusinya.

## Setup saat pertama terinstal

## Full instal langsung, tanpa banyak tanya (29 Des 2026)

Instal pertama, `UPDATE SKILL KE VERSI TERBARU GITHUB`, dan
`RESET ATURAN KE DEFAULT GITHUB` semuanya **full instal
langsung dalam satu perintah, tanpa banyak tanya lagi**:
folder `BAHAN VIDEO` -> `VO`, chat per divisi + chat per akun
TikTok dibuat dan dipin urutan Main chat -> NEXFLOW ->
NEXABOT -> EDIT VIDEO -> UPLOAD TIKTOK -> ANALYS -> NASKAH,
motlab terinstal, backup harian jam 06.00 dibuat, dan
Dashboard Space langsung dibuat/diperbarui full dari paket
master `assets/dashboard-master/` apa adanya (hanya data
pengguna diganti) lalu ditampilkan ke pengguna.  - **Prompt default terbaru otomatis (2027-01-02.2):** perintah `UPDATE SKILL KE VERSI TERBARU GITHUB` otomatis menerapkan prompt default terbaru (produk WANITA dan produk LAKI-LAKI sesuai seksi "Aturan terbaru (2 Jan 2027) — prompt default wanita & laki-laki" di README dan `references/kerangka-kerja.md`) menggantikan prompt lama, tanpa user perlu menempel manual. Aturan yang sama berlaku untuk instalasi baru dan reset (`RESET ATURAN KE DEFAULT GITHUB`).

Default langsung dipakai, **jangan ditanyakan di awal**:
produksi **NexFlow saja** + **VO laki-laki**. Tambah Nexabot
atau ganti VO perempuan hanya bila pengguna minta sendiri
nanti. Satu-satunya yang butuh pengguna adalah login
akunnya sendiri (Google Drive, NexFlow, TikTok; Nexabot
hanya bila nanti diaktifkan) — itu bukan pertanyaan pilihan,
langsung pandu satu per satu di chat utama lewat kartu
aman/takeover browser.

Space adalah bagian dari **akun Muse pengguna**, bukan
per perangkat: sekali terinstal, Space + chat divisi muncul
di semua perangkat yang login akun Muse yang sama
(HP, web, desktop). Perangkat baru login akun yang sama
**tidak perlu instal ulang**. Bila di perangkat baru Space
belum muncul atau tampilannya beda, satu perintah
`UPDATE SKILL KE VERSI TERBARU GITHUB` memperbaikinya full
tanpa tanya, dan tidak boleh berhenti di jawaban
"belum ada update baru".

- Buat folder kerja lokal dengan menjalankan
  `scripts/setup-lokal.sh` dari repo ini, atau buat manual:
  `~/workspace/pembelajaran/`, `~/workspace/produksi/`,
  `~/workspace/editing/`, `~/workspace/upload/`.
- Salin `references/kerangka-kerja.md` menjadi
  `~/workspace/pembelajaran/00-KERANGKA-KERJA-UTAMA.md` sebagai
  dokumen kerja pengguna.
- Buat chat per divisi dengan `chat.create` bila belum ada, beri
  nama persis: `ANALYS`, `NEXABOT — Generate Video`,
  `NEXFLOW — Generate Video`, `EDIT VIDEO`, `UPLOAD TIKTOK`,
  `NASKAH`.
  Chat utama berperan koordinator.
  Urutan sidebar wajib persis seperti ini dari atas:
  Main chat, NEXFLOW — Generate Video,
  NEXABOT — Generate Video, EDIT VIDEO, UPLOAD TIKTOK,
  ANALYS, NASKAH. Buat chat divisi mengikuti urutan itu,
  lalu pin semuanya (bila alat pin tersedia) supaya
  urutannya tidak berubah mengikuti aktivitas terakhir.
  Bila pin hanya bisa manual di aplikasi pengguna, pandu
  pengguna mem-pin satu per satu mengikuti urutan di atas
  sampai sidebar sama persis. Chat NEXABOT tetap dibuat dan
  dipin walau default produksi NexFlow saja, supaya siap
  bila pengguna nanti minta mengaktifkannya.
- Kirim instruksi awal tiap divisi dengan `chat.send_message`,
  memakai template di kerangka kerja. Tiap divisi hanya
  melaporkan pekerjaannya sendiri.
- Pandu pengguna menghubungkan Google Drive lewat konektor
  Drive Muse. Setelah terhubung, folder awalan yang dibuat
  cukup: `BAHAN VIDEO` -> `VO` saja (nama folder utama bisa
  dipilih pengguna, bawaan: `BAHAN VIDEO`). Folder kategori,
  merek, dan produk TIDAK dibuat di awal; nanti tergantung
  produk apa yang pengguna input via link, ANALYS membuat
  folder sesuai produknya lalu subfolder lainnya
  (kategori -> merek -> produk/warna). Jangan menduplikasi
  folder yang sudah ada.
- Jangan tanya pilihan setup di awal. Default langsung:
  produksi NexFlow saja + VO laki-laki, simpan sebagai
  default pengguna. Tambah Nexabot / ganti VO perempuan
  hanya bila pengguna minta sendiri nanti.
- Pandu pengguna login sendiri di browser VM/cloud Muse
  satu per satu: Google Drive, NexFlow (nexflow.my.id),
  TikTok Studio. Nexabot (nexabot.id/video-generator) hanya
  bila pengguna nanti minta mengaktifkannya. Password/OTP tidak pernah lewat chat, gunakan
  kartu aman browser. Semua divisi bekerja di VM Muse, bukan
  di PC/Chrome pengguna.
- Instal motlab dari https://github.com/staryone/motlab ke
  `~/workspace/tools/motlab`, pasang skill motlab, motlab-assets,
  motlab-styles ke `~/workspace/custom-skills/`, lalu jalankan
  pemeriksaan `motlab doctor`. Pastikan ffmpeg tersedia.
- Verifikasi status tiap akun dan paket (misalnya Unlimited
  aktif sampai kapan, saldo kredit) dan laporkan kesiapan ke
  pengguna. Tunggu perintah pengguna sebelum render, upload,
  atau posting apa pun.
- Buat dashboard cermin sebagai Space Muse di akun pengguna
  (di dalam Muse saja, bukan web luar) mengikuti aturan
  "Dashboard cermin (Space Muse)" di bawah, lalu tunjukkan
  Space itu ke pengguna sebagai tempat memantau dan memberi
  perintah.

## Alur kerja harian

- ANALYS menerima link produk dari pengguna, menganalisa
  kategori, brand, dan produk, lalu menyiapkan folder Drive.
  **Analisa wajib cepat, jangan lama-lama** (sering lama,
  ini instruksi tegas): kerjakan secepatnya, paralel bila
  bisa — langsung ambil foto produk, buat foldernya, simpan
  gambarnya, lalu lapor. Jangan menunggu berlarut, jangan
  menunda langkah yang bisa dikerjakan sekarang, dan jangan
  membuat pengguna menunggu tanpa progres. Folder Drive:
  kategori, folder nama brand, subfolder produk berpola
  `BRAND 1`, `BRAND 2`, dan seterusnya. Ambil hanya 2 warna
  netral per produk, tiap warna subfolder sendiri berisi
  4 gambar produk. Foto tersimpan tanpa wajah (potong di
  bawah dagu/leher, torso saja) dan produk terlihat jelas
  utuh (dipakai torso atau ghost mannequin), tidak memakai
  foto terlipat/flatlay. Folder yang sudah ada tidak
  diduplikasi. Produk anak: video disesuaikan dan tidak
  di-try-on oleh karakter dewasa, cukup produk ditampilkan.
- Divisi produksi (NEXABOT hanya di Nexabot, NEXFLOW hanya di
  NexFlow) memakai mode Ingredients to Video, durasi 15 detik,
  portrait 9:16, 5 foto referensi: 1 foto karakter dan
  4 foto produk dari Drive.
- Antrean produksi selalu dipenuhi sampai 5 proses, submit
  berurutan menghormati cooldown, tolak Booster berbayar.
  Prioritas produk yang belum punya video, lalu yang paling
  sedikit videonya. Nomor seri dikoordinasikan antar divisi
  agar tidak dobel.
- Prompt default dikunci, hanya kata produk yang diganti
  sesuai produknya. Karakter tidak dijelaskan di prompt,
  cukup gunakan karakter dari foto yang di-upload. Prompt
  mengikuti kerangka kerja: karakter dan produk persis
  referensi, awalan produk dalam plastik kemasan (bukan box),
  background sesuai referensi pengguna, efek bokeh (subjek
  tajam, background blur lembut tapi dikenali), tanpa gambar
  keranjang kuning, tanpa teks/logo/watermark, tanpa VO
  bawaan. Karakter masuk dari samping luar kamera ke arah
  kamera, bukan jatuh dari atas.
- QC sebelum download: portrait 9:16 saja (landscape gagal),
  karakter sama persis referensi, produk sama persis
  referensi, gerakan sesuai prompt, background sesuai.
  Lolos QC: Remove Watermark dulu, baru download, lalu
  serahkan ke EDIT VIDEO dan langsung produksi lagi.
  Video Galeri NexFlow yang sudah tersimpan ke Drive dihapus.
- EDIT VIDEO mengedit semua video yang masuk dengan aturan
  tetap tanpa menunggu penjelasan ulang: grading warna tajam
  netral, watermark bersih, upscale 1080x1920, VO bawaan
  dihilangkan saat edit bila ada, pasang VO yang sesuai dari
  folder VO Drive dan verifikasi VO benar-benar masuk, efek
  suara natural tetap jelas, backsound bawaan video
  dikecilkan pelan di bawah VO (editing tidak menambah
  musik latar sendiri),
  VO paling jelas. Simpan 1 pasang video dan thumbnail nama
  sama ke folder brand di Drive, nomor seri berikutnya yang
  kosong.
- NASKAH membuat naskah sekaligus file VO. Pengguna tidak
  perlu punya database VO: setiap ANALYS menerima link dan
  menyiapkan produk baru, NASKAH otomatis membuat 5 VO
  berbeda untuk produk itu sesuai produknya, durasi 15
  detik, naskah 40-45 kata untuk tempo cepat, memakai suara
  laki-laki sebagai default (diganti perempuan hanya bila
  pengguna minta; bawaan: suara
  Indonesia agak cepat, gaya santai seperti bicara dengan
  teman). File VO disimpan ke folder VO Drive sebagai
  database VO pengguna, durasi dipaskan 15 detik dengan
  penyesuaian tempo, tidak dipotong. Bila pengguna mengirim
  file VO sendiri, VO pengguna yang dipakai. Naskahnya
  disimpan sebagai `naskah-vo-<brand>-harga-15detik.txt`
  di folder kategori.
- UPLOAD TIKTOK bekerja saat pengguna memberi tugas dan
  jam upload, atau bila pengguna memilih opsi upload
  otomatis kuota harian (kuota/hari + durasi dari pengguna,
  Muse mengatur jam dan pembagian semua brand kebagian).
  Upload realtime satu-satu berjarak lewat TikTok Studio,
  tidak memakai fitur Schedule. Sesudah terverifikasi
  tayang, pasangan video + thumbnail dipindah ke subfolder
  `SUDAH UPLOAD TIKTOK` di folder brand-nya. Video berurutan tidak
  mengulang brand, VO, atau motif yang sama. Caption singkat
  dan hashtag relevan, cover thumbnail pasangan dengan wajah
  jelas, tautan produk 1 sampai 5 dari toko brand tersebut
  dengan produk di video sebagai tautan pertama.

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
  Space yang sudah ada, dibuat dari paket Space master
  `assets/dashboard-master/` (spesifikasi terkunci
  `references/template-dashboard-space.md`, video + naskah
  tutorial Bagian 1-7 di `assets/dashboard-master/tutorial/`)
  dipasang apa adanya dengan UI dan isi sama persis seperti
  master (warna, font, urutan menu, susunan
  kartu, tombol, dan label terkunci di template; yang beda
  hanya data pengguna), isi lengkap sesuai bagian
  "Dashboard cermin (Space Muse)" di bawah — status
  produksi, tombol perintah siap copas, stok per
  kategori/brand, jadwal upload, produk baru, tutorial
  Bagian 1-7 yang bisa diklik, panel perintah per
  divisi, halaman Koneksi & Login, dan tombol Update
  Skill/Reset; (3) tampilkan/tunjukkan Space-nya ke
  pengguna. Jangan berhenti di memperbarui aturan saja
  dan jangan menyuruh pengguna mengetik perintah terpisah
  untuk membuat dashboard. Laporkan ringkas apa yang
  berubah dan bahwa dashboard-nya sudah jadi/diperbarui.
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

## Reset aturan ke default GitHub

- Kata kunci resmi: `RESET ATURAN KE DEFAULT GITHUB`.
  Kenali juga variasi seperti "kembalikan ke settingan awal
  GitHub" atau "reset aturan ke default".
- Sekali perintah itu juga langsung jadi semua, pengguna
  tidak perlu mengetik perintah lain. Bila pengguna
  mengirim kata kunci itu: baca ulang skill dan kerangka
  kerja terbaru dari repo GitHub, kembalikan aturan lokal
  dan MD tiap divisi ke aturan awal/default seperti
  pertama terinstal, buatkan Space dashboard cermin bila
  belum ada atau perbarui Space yang sudah ada sesuai
  default, dibuat dari paket Space master
  `assets/dashboard-master/` dipasang apa adanya dengan UI
  dan isi sama persis seperti master (isi lengkap seperti pada update
  skill di atas),
  tampilkan/tunjukkan Space-nya. Default kembali ke
  NexFlow saja + VO laki-laki tanpa ditanyakan lagi.
- Login tetap: Google Drive, NexFlow, Nexabot, dan TikTok
  tidak perlu login ulang. File pengguna tetap: produk, VO,
  video hasil, dan folder Drive tidak dihapus. Yang direset
  hanya aturannya.

## Audit berkala folder

- Audit folder bahan Drive secara berkala (bawaan tiap
  malam): cocokkan kategori folder brand dengan jenis
  produk dan awalan nama file video+thumbnail.
- Yang salah kategori dipindahkan ke kategori yang benar,
  nama file disesuaikan, pasangan video+thumbnail selalu
  pindah bersama, cek tabrakan nama dulu. Ragu jenis
  produknya: cek thumbnail/foto produk, tetap ragu jangan
  pindah, tanyakan ke pengguna. Jangan menghapus file.
- Lapor hanya bila ada yang dipindahkan, ada keraguan,
  atau audit gagal.

## Dokumentasi dan backup

- Catat pembelajaran di file MD terpisah per divisi di
  `~/workspace/pembelajaran/` dan simpan ke folder bahan di
  Drive. Update file yang sama, jangan membuat duplikat.
- MD hanya diupdate bila ada perubahan aturan atau pengguna
  menyuruh catat/update. Hasil kerja rutin dilaporkan di chat.
- Auto backup data ke Drive pengguna setiap hari jam 06.00
  pagi waktu pengguna, update otomatis: saat instal/setup,
  buat jadwal backup harian jam 06.00 itu (misalnya dengan
  `cron.add`). Yang dibackup: dokumen kerja/MD pembelajaran
  tiap divisi + file master, diupdate ke file yang sama di
  Drive pengguna tanpa duplikat. Diam bila aman, lapor hanya
  bila backup gagal atau ada file baru yang pertama kali
  dibackup.

## Batas keras

- Jangan membayar, top-up, membeli kredit, memperpanjang
  langganan, atau klik Booster berbayar tanpa izin eksplisit
  pengguna. Paket habis: berhenti dan laporkan.
- Jangan upload/posting TikTok sebelum pengguna memberi
  tugas dan jamnya, atau memberi kuota harian + durasi
  untuk opsi upload otomatis.
- Saat pengguna masih mengajari, dengarkan dulu dan jangan
  bertindak sebelum pengguna selesai dan memberi izin.
- Jangan menyimpan password, token, atau data pribadi ke
  file MD, repo, atau memori.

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
maupun reset aturan (lihat kedua bagian di atas): bila
Space dashboard belum ada, buatkan saat itu juga; bila
sudah ada, perbarui ke isi/fitur terbaru. Pengguna tidak
perlu mengetik perintah terpisah untuk dashboard. Dashboard ini
jalan di dalam Space Muse saja, bukan web luar: pengguna
membukanya dari aplikasi Muse di device-nya masing-masing.
Semua akun dan langganan tetap punya pengguna sendiri
(Muse, NexFlow/Nexabot, TikTok, Google Drive); dashboard
hanya cermin prosesnya, bukan pengganti akun-akun itu, dan
bukan tampilan layar VM mentah.

UI dan isi dashboard WAJIB sama persis dengan master di semua
akun: Space dipasang dari paket Space master
`assets/dashboard-master/` apa adanya — spesifikasi terkunci
`references/template-dashboard-space.md`, video tutorial
Bagian 1-7 dan naskahnya dari `assets/dashboard-master/tutorial/`
dipakai langsung di panel Tutorial. DILARANG menggambar ulang
dari nol, mengganti isi, atau menyesuaikan dashboard ke pipeline
lain (mis. mengganti tutorial, menu, atau koneksi TikTok dengan
layanan lain); bila Space bisa disalin apa adanya dari paket,
lakukan itu, bila harus dibangun, bangun mengikuti paket dan
template master persis. Mengikuti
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
update skill, dan reset aturan.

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
data pribadi apa pun. Sinkronisasi ini WAJIB otomatis dari Drive pengguna sendiri mengikuti §6 template-dashboard-space.md: inventaris folder Drive pengguna → tulis data-sinkron-drive.json → dashboard membaca file itu, stok dihitung dari pasangan mp4+jpg per kategori/brand (folder SUDAH UPLOAD TIKTOK tidak dihitung), jadwal refresh harian terpasang saat instalasi/update/reset dalam perintah yang sama, dan angka yang belum terverifikasi dikosongkan, bukan diisi data contoh.

### BG senja per brand, paket warna, baju matching, kompres, VO hook, kamera (24 Des 2026)

- **BG senja per brand:** tiap brand punya background sendiri,
  konsep atap rumah + outdoor suasana senja, disimpan di folder
  database BG di Drive pengguna dan dipetakan brand -> BG.
  Produksi brand itu wajib memakai BG-nya sendiri sebagai
  image 5, tidak pinjam BG brand lain. Brand baru masuk:
  langsung buatkan BG senja baru khusus brand itu, masukkan
  database, dan catat pemetaannya. BG dibuat terasa hidup di
  prompt: awan bergerak pelan, burung terbang sesekali,
  daun/tanaman bergoyang kena angin sore, cahaya senja
  berubah halus — tetap realistis, balance, tidak
  mengalihkan dari produk. QC mengikuti BG brand itu.
- **Produk paket:** produk 1 harga dapat 2/3/4 pcs wajib
  menunjukkan varian warnanya di video — semua warna dalam
  paket ditampilkan, bukan satu warna saja.
- **Baju awal karakter:** tidak harus selalu hitam;
  sesuaikan warna/gaya pakaian awal karakter dengan produk
  yang dipromosikan supaya matching.
- **Kompres hasil edit:** video final 15 detik 1080x1920
  target 5-15 MB tanpa mengurangi kualitas visual berarti
  (mis. H.264 CRF 23, maxrate 8M, bufsize 16M, AAC 160k,
  faststart). Cek ukuran sebelum upload Drive; di atas
  20 MB wajib encode ulang, jangan upload dulu.
- **VO 5 per produk, hook beda-beda:** tiap produk dibuatkan
  5 VO dengan hook/jenis naskah berbeda (mis. hook "baru
  nemu", perbandingan harga, masalah-solusi, padu outfit,
  urgensi promo), diputar bergantian tanpa pengulangan
  berurutan.
- **Prompt video default:** konsep OOTD tetap default —
  gerakan cepat dan dinamis, transisi smooth, kamera tidak
  statis (bergerak halus mengikuti aksi, variasi angle
  seperlunya) tapi tidak muter-muter berlebihan.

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

### Aturan gambar umum (1 Jan 2027)

Bagian ini aturan terbaru dan menggantikan aturan lama yang bertentangan (background berbeda per brand, referensi 1 karakter + 4 produk, link produk 1–5, thumbnail frame video).

- **QC gambar sebelum disimpan/di-upload:** cek ulang semua gambar konsep/referensi SEBELUM masuk penyimpanan. Produk harus persis foto asli (warna, model, detail saku, lipit, motif, kancing, bordir), karakter konsisten dengan referensi pengguna, background konsisten, pose sesuai konsep. Yang tidak sesuai jangan disimpan dulu — generate ulang.
- **Konsep 3 foto per produk/warna:** (1) karakter memegang produk dalam plastik/kemasan, (2) karakter memegang produk dengan 2 tangan terbentang di bahu depan badan, produk terlihat utuh, (3) karakter memakai produk saja. Karakter dan background mengikuti referensi pengguna sendiri, konsisten di ketiga foto. Foto lama yang diganti boleh di-trash; thumbnail pasangan video dan file data jangan dihapus.
- **Thumbnail/cover:** pakai foto konsep ke-2 (pegang produk 2 tangan terbentang), bukan frame video. Wajah jelas, produk utuh, tanpa teks/overlay.
- **Foto produk referensi:** 3 foto per warna, tanpa wajah, produk utuh jelas, tidak terlipat/flatlay yang menyembunyikan detail.
- **Referensi generate:** 1 karakter + 3 foto produk + 1 background = 5 referensi. Rotasi gambar referensi produk dari folder yang sama, termasuk kolase yang detailnya terbaca; jangan itu-itu terus.
- **Background konsisten:** satu konsep background yang sama untuk semua produk pengguna (mis. dinding roster putih + tanaman + vas), konsisten di foto konsep dan video.
- **Workflow umum:** generate diprioritaskan ke jalur paling akurat (gerakan, produk, voice) yang paketnya aktif; dress dan produk baru difokuskan ke jalur terbaik. Jalur pendukung boleh 720 lalu upscale 1080 saat edit dengan QC ketat. Prompt default copy-paste persis, hanya harga hook disesuaikan di atas harga asli; jangan mengarang harga. Upload realtime bukan Schedule, link produk maksimal 2 dari 1 toko yang sama dan semua video wajib ada link — showcase kosong, rotasi dulu ke produk lain yang ada linknya dan beri tahu pengguna. Label AI tidak diaktifkan. Kerja cepat, antrean penuh, paralel, anti-dobel, laporan ringkas. Login/QR/OTP dan bayar/top-up selalu pengguna.
Versi aturan: 2027-01-02.2 (prompt default wanita & laki-laki; UPDATE SKILL otomatis menerapkan prompt default terbaru tanpa tempel manual; sebelumnya 2027-01-02.1 (edit dialog tidak jelas/berulang default auto-editor + nama file tetap nama produk; 

### Edit dialog tidak jelas/berulang (2 Jan 2027)

- **Default:** dialog/VO bawaan yang ada kata/frasa berulang atau potongan tidak jelas di tengah dipotong rapi, bukan dibuang/dibiarkan: (1) transkrip audio dengan whisper lokal sampai timestamp per kata, (2) potong persis rentang cacatnya memakai auto-editor (binary resmi WyattBlue/auto-editor, CLI ringan headless tanpa GPU) `--when-inactive nil --cut-out AWALs,AKHIRs`, (3) transkrip ulang hasil edit dan verifikasi hook-review-CTA utuh sebelum upscale/simpan pasangan.
- **Nama file tetap nama produk:** pasangan final video+thumbnail memakai nama produk + nomor lanjut seperti biasa, nama sama; jangan ada embel-embel nama alat/metode edit di nama file final.
- **Batas:** CTA hilang/garbled total atau dialog rusak menyeluruh tidak cukup dipotong — pakai VO donor produk serupa yang voicenya sempurna, lalu VO cadangan pengguna. Aturan edit lain (upscale, grading, loudnorm, thumbnail, anti-dobel nomor) tetap berlaku.

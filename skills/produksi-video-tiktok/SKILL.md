# Produksi Video TikTok per Divisi

Baca `references/kerangka-kerja.md` di folder skill ini secara
penuh sebelum setup atau produksi pertama. File itu sumber aturan
lengkapnya. Skill ini ringkasan eksekusinya.

## Setup saat pertama terinstal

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
  sampai sidebar sama persis. Bila pengguna memilih
  NexFlow saja, chat NEXABOT tidak dibuat dan urutan
  sisanya tetap sama.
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
- Tanyakan sekali saja saat setup awal, lalu simpan sebagai
  default pengguna: (1) produksi memakai NexFlow saja, atau
  NexFlow + Nexabot dua-duanya; (2) VO memakai suara wanita
  atau pria. Jangan tanya lagi untuk produk berikutnya,
  kecuali pengguna minta ganti.
- Pandu pengguna login sendiri di browser VM/cloud Muse:
  NexFlow (nexflow.my.id), Nexabot (nexabot.id/video-generator)
  hanya bila pengguna memilih dua-duanya, TikTok Studio. Password/OTP tidak pernah lewat chat, gunakan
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
  suara natural tetap jelas, musik latar dikecilkan sedikit,
  VO paling jelas. Simpan 1 pasang video dan thumbnail nama
  sama ke folder brand di Drive, nomor seri berikutnya yang
  kosong.
- NASKAH membuat naskah sekaligus file VO. Pengguna tidak
  perlu punya database VO: setiap ANALYS menerima link dan
  menyiapkan produk baru, NASKAH otomatis membuat 5 VO
  berbeda untuk produk itu sesuai produknya, durasi 15
  detik, naskah 40-45 kata untuk tempo cepat, memakai suara
  wanita/pria pilihan pengguna saat setup (bawaan: suara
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
  tampilkan/tunjukkan Space-nya, lalu tanyakan lagi dua
  pilihan setup (NexFlow saja atau dua-duanya; VO wanita
  atau pria).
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
skill) dan pilihan setup (mis. kartu NEXABOT hanya tampil
bila dipilih). Aturan ini berlaku sama pada instalasi baru,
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
  utama, NEXFLOW, NEXABOT bila ada, EDIT VIDEO,
  UPLOAD TIKTOK, ANALYS, NASKAH), mengetik perintah di
  Space, lalu mengirimnya. Perintah tercatat di dashboard
  dan Muse meneruskannya ke chat divisi terkait; statusnya
  (menunggu/diteruskan/selesai) dan riwayat perintah
  terakhir tampil di dashboard supaya bisa dipantau. Tulis
  jujur di dashboard: perintah diteruskan Muse ke divisi,
  bukan chat langsung real-time ke VM.
- Halaman Koneksi & Login di dalam Space: kartu TikTok,
  NexFlow, Nexabot (bila dipilih), Google Drive, dan Muse,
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
data pribadi apa pun.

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

### Prompt default affiliate vlog ASMR, watermark Clean, backsound pelan (24 Des 2026)

Bagian ini menggantikan gaya prompt default sebelumnya.

- **Prompt default video:** gaya affiliate vlog ASMR tanpa
  dialog, fotorealistis, format vertikal 9:16, durasi tepat
  16 detik. Karakter, produk, dan latar memakai gambar
  referensi yang diberikan; identitas wajah, bentuk tubuh,
  dan seluruh detail asli produk dipertahankan. Produk yang
  diperlihatkan harus sama persis dengan produk yang
  digunakan/dikenakan model. Tanpa dialog, tanpa voice over
  bawaan, tanpa gerakan bibir berbicara; VO memakai file VO
  dari Drive saat editing. Tanpa subtitle, tulisan tambahan,
  logo, ikon keranjang kuning, dan watermark.
- **Urutan adegan wajib:** (1) latar kosong, karakter masuk
  dari samping frame membawa produk yang masih dalam kemasan
  plastik, ekspresi ceria/percaya diri, joget ringan natural
  dan energik, perlihatkan kemasan ke kamera; (2) buka
  kemasan plastik, keluarkan dan tunjukkan produk utuh lalu
  dekatkan ke kamera untuk detail, tekstur, bentuk, warna,
  dan fitur pentingnya, sesuaikan demonstrasi dengan jenis
  produk (produk paket tetap menunjukkan semua varian
  warnanya; produk anak hanya ditampilkan, tidak di-try-on
  karakter dewasa); (3) karakter keluar sepenuhnya dari
  frame sampai latar kosong sesaat, lalu jump cut masuk lagi
  dengan produk yang sama sudah digunakan/dikenakan — tidak
  ada perubahan ajaib di depan kamera; (4) demonstrasi
  produk natural dan percaya diri, tunjukkan cara pakai,
  detail, tampilan/hasil pemakaian, pose aktif, putar badan
  bila relevan, tunjuk detail penting; (5) CTA: hadap kamera,
  senyum percaya diri, angkat tangan kanan dan tunjuk dengan
  jari telunjuk ke bawah kiri layar, pertahankan pose sampai
  video berakhir.
- **Kamera dinamis, angle beda tiap video:** kamera wajib
  selalu bergerak dan tidak boleh terasa diam/monoton.
  Variasikan wide shot, medium shot, close-up, extreme
  close-up detail, side angle, tracking mengikuti gerakan,
  dynamic zoom-in/zoom-out, pan/tilt/dolly halus, dan sedikit
  orbit/pindah perspektif; jangan memakai satu angle terlalu
  lama, tiap beberapa detik ada perubahan framing, sudut,
  atau pergerakan kamera. Tiap video angle-nya dibedakan dari
  video sebelumnya supaya tidak monoton, tapi kamera tidak
  muter-muter berlebihan sampai pusing/mengganggu produk.
  Gerakan karakter cepat, luwes, natural; transisi smooth;
  hindari gerakan kaku, slow motion, dan model berdiri diam
  seperti patung.
- **Download wajib bersih:** sesudah QC lolos, wajib klik
  **REMOVE WATERMARK** dulu dan tunggu sampai label/status
  **Clean** muncul, baru download versi bersihnya. Dilarang
  download versi ber-watermark untuk diteruskan ke EDIT
  VIDEO/Drive. Cek hasil download benar-benar bersih sebelum
  serah terima.
- **Backsound pelan:** pakai backsound/musik instrumental
  yang sesuai suasana video/produk, tapi volumenya pelan di
  bawah VO. VO dari Drive harus paling jelas/dominan;
  backsound dan suara bawaan tidak boleh menutupi VO.

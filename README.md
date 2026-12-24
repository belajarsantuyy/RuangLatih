# RuangLatih Mandiri

**[Panduan menerbitkan website dari GitHub melalui Render](TERBITKAN.md)**

Aplikasi persiapan TKA Matematika SMP 2027 untuk satu server Node.js 24 dan basis data SQLite. Peserta masuk dengan kode email sekali pakai. Kode untuk masuk berbeda dari token akses paket. Tidak ada kebutuhan ChatGPT, Firebase, nomor telepon, SMS atau sandi peserta.

**Simpan ZIP ini secara pribadi.** Isinya termasuk seluruh soal dan kunci. Bagikan kepada peserta hanya alamat situs setelah aplikasi terpasang. Folder yang dapat diakses lewat HTTP hanya berisi aset dalam public. Jangan unggah seluruh proyek ke direktori web terbuka.

## 1. Mencoba di komputer

1. Ekstrak ZIP. Pasang [Node.js 24](https://nodejs.org/en/download) versi 24.14 atau lebih baru dalam seri 24.
2. Di Windows, klik dua kali MULAI-DEMO.bat. Untuk macOS atau Linux, buka terminal di folder proyek dan jalankan `node server/start.mjs --demo`. Versi demo menyertakan hasil kompilasi sehingga tidak memerlukan npm install.
3. Buka [RuangLatih lokal](http://127.0.0.1:3210) pada komputer yang sama. Biarkan jendela terminal terbuka sampai selesai.
4. Pilih **Coba Gratis → Masuk dengan email**. Pilih **peserta** untuk memakai siswa@contoh.test. Klik **Kirim kode masuk**. Salin enam angka dari kotak masuk simulasi ke kolom kode. Pilih **Verifikasi dan masuk → Mulai simulasi**.
5. Untuk mencoba pengelolaan, keluar lalu masuk sebagai admin@contoh.test melalui tombol **administrator**. Pilih **Kelola**, pilih Paket 1, lalu buka **Token**. Masukkan kode peserta fiktif, misalnya Siswa 001. Buat dan salin token.
6. Keluar, masuk sebagai peserta lagi dan masukkan token tersebut di Paket 1. Setelah selesai, buka **Riwayat** untuk memeriksa nilai serta pembahasan. Administrator dapat mengunduh hasil dari **Kelola → Rekap nilai → Unduh CSV**.
7. Tekan Ctrl+C di terminal untuk menghentikan demo. Data latihan disimpan di data-demo. Gunakan hanya data fiktif. Demo tidak mengirim email dan tidak melakukan pembayaran. Jangan teruskan port demo ke internet.

Jika belum melihat tampilan, pastikan berkas sudah diekstrak dan port 3210 sedang kosong. Membuka public/index.html secara langsung tidak menjalankan server.

## 2. Paket dan akun

| Paket | Soal | Waktu awal | Akses |
| --- | ---: | ---: | --- |
| Simulasi gratis | 20 | 60 menit | Email terverifikasi tanpa token |
| Paket 1 | 20 | 60 menit | Satu token per akun dan paket |
| Paket 2 | 20 | 60 menit | Satu token per akun dan paket |

Simulasi berisi 10 soal mudah, 5 sedang dan 5 sulit. Nilai tertinggi 100. Semua jawaban dalam satu butir kompleks harus tepat untuk mendapatkan poin. Durasi dan visibilitas dapat diubah dari Pengaturan. Waktu tetap berjalan saat halaman ditutup. Token yang sudah terhubung ditampilkan lagi kepada pemilik setiap kali membuka paket. Peserta cukup masuk dengan alamat email yang sama.

Pendaftaran otomatis berlangsung setelah kode pertama berhasil diverifikasi. Kode berlaku 5 menit, maksimal 5 percobaan salah, dan jeda pengiriman ulang 60 detik. Kode terbaru menggantikan kode lama. Sesi berlaku 12 jam. Keluar dari akun setelah memakai komputer bersama. Saat memasukkan data peserta untuk membuat token, gunakan kode peserta tanpa nama lengkap.

Akun, token, dan riwayat terdahulu di situs ChatGPT tidak diimpor. Versi ini memulai basis data baru. Sebelum berpindah, unduh rekap dan daftar token lama secara privat dari situs asal. Rencanakan pencocokan pemilik akun serta pemberian token pengganti. Hindari memberikan akses hanya berdasarkan nama yang sama. Situs asal tetap terpisah.

## 3. Menyiapkan layanan publik

Gunakan satu server dengan Node.js 24, HTTPS dan direktori data persisten. Nama domain dapat berupa subdomain HTTPS dari penyedia hosting. Server statis tanpa dukungan Node.js tidak dapat memverifikasi kode. Untuk Docker, gunakan Dockerfile yang disertakan dan pasang volume tulis pada /data milik pengguna node. Jangan pakai lebih dari satu replika untuk rancangan SQLite ini. Lakukan uji beban sebelum mengundang banyak peserta sekaligus.

1. Simpan proyek di lokasi privat. Buat salinan .env.example bernama .env atau atur variabel melalui panel rahasia hosting. Jangan unggah .env ke repositori kode. Docker membaca variabel dari lingkungan layanan.
2. Isi APP_ORIGIN dengan alamat HTTPS persis tanpa garis miring terakhir. Isi ADMIN_EMAIL dengan satu alamat email administrator yang Anda kuasai. Administrator tetap harus memasukkan kode yang dikirim ke alamat itu. Aktifkan verifikasi dua langkah pada kotak masuk administrator.
3. Buat OTP_SECRET di server. Jalankan perintah di bawah, lalu masukkan keluarannya ke penyimpanan rahasia. Jangan kirimkan hasilnya ke percakapan.

```sh
node -e "console.log(require('node:crypto').randomBytes(48).toString('hex'))"
```

4. Tentukan DATA_DIR yang permanen dan dapat ditulis. Atur pengiriman SMTP sesuai bagian 4. Untuk proses lokal di belakang proxy, pertahankan BIND_ADDRESS=127.0.0.1. Pada layanan kontainer terisolasi, gunakan 0.0.0.0 hanya jika akses dari luar wajib melalui proxy HTTPS.
5. Proxy harus mempertahankan header Host sesuai APP_ORIGIN. Jika memakai TRUST_PROXY=1, pastikan proxy menimpa X-Real-IP dengan IP pengunjung dan port internal tidak terbuka langsung. Jika tidak, batas permintaan dapat dipakai bersama seluruh peserta di belakang proxy. Tambahkan pembatasan laju pada proxy, khususnya saat uji massal.
6. Jalankan perintah berikut dari folder aplikasi untuk memakai hasil kompilasi yang disertakan.

```sh
npm ci --omit=dev --ignore-scripts
npm start
```

7. Coba dengan dua alamat berbeda, periksa penerimaan kode, ulangi simulasi, uji pembatasan token dan ekspor rekap. Berikan informasi penggunaan data, kontak pengelola dan masa penyimpanan kepada peserta. Simpan cadangan melalui mekanisme pencadangan SQLite atau hentikan server sebelum menyalin folder data lengkap. Uji pemulihan di lokasi terpisah.

## 4. Email sungguhan

Peserta dapat memakai Gmail atau penyedia email lain. Pengelola perlu akun pengirim SMTP. Gunakan penyedia email transaksional untuk penggunaan massal. Isi SMTP_HOST, SMTP_PORT, SMTP_USER, SMTP_PASS, dan MAIL_FROM sesuai konfigurasi penyedia. Aplikasi memakai TLS pada 465 atau STARTTLS pada 587. Alamat pengirim harus diizinkan oleh penyedia.

Untuk uji kecil dengan Gmail pengirim, gunakan smtp.gmail.com, port 465, serta alamat Gmail pengirim sebagai SMTP_USER dan MAIL_FROM. Gunakan sandi aplikasi terpisah untuk SMTP_PASS jika akun mendukungnya. Jangan gunakan sandi utama. Sandi aplikasi memerlukan verifikasi dua langkah dan dapat dibatasi oleh kebijakan akun. Rujuk [panduan Google](https://support.google.com/accounts/answer/185833?hl=id) dan [pengaturan SMTP](https://nodemailer.com/smtp).

Pada server publik kode hanya dikirim melalui email. Jika pesan tidak diterima, periksa spam, batas pengiriman, izin SMTP, dan akses jaringan keluar. Jangan meminta peserta memberikan kode masuk kepada admin. Administrator dapat membantu dengan token paket.

## 5. Pembayaran opsional

MIDTRANS_MODE=off dan kedua harga 0 merupakan pengaturan awal. Paket utama tetap bisa diakses dengan token manual. Tidak ada transaksi nyata saat demo.

Integrasi menggunakan halaman pembayaran Midtrans Snap. Ketersediaan QRIS bergantung pada metode yang aktif di akun merchant. Gunakan lingkungan sandbox tersendiri, kunci sandbox, serta data uji. Isi HARGA_PAKET_1 dan HARGA_PAKET_2 dalam rupiah bulat tanpa tanda baca. Nilai 0 menonaktifkan penjualan untuk paket tersebut. Simpan MIDTRANS_SERVER_KEY hanya di server. Pilih sandbox sebagai MIDTRANS_MODE.

Di panel merchant, arahkan notifikasi pembayaran ke alamat situs diikuti /api/midtrans. Lakukan transaksi sandbox dengan akun uji. Setelah kembali, periksa status pembayaran pada paket. Server memeriksa nilai, mata uang, identitas pesanan dan status melalui Midtrans. Status settlement yang cocok menghasilkan token yang terikat pada akun. Notifikasi berulang untuk pesanan yang sama tidak membuat token kedua. Pembayaran yang masih menunggu tidak langsung memberi akses. Catat dan tinjau pesanan bermasalah melalui dasbor merchant. Pengembalian dana dan pencabutan token sesudahnya harus ditangani manual melalui dasbor merchant dan menu Token.

Sebelum memilih mode production gunakan basis data produksi yang terpisah dari sandbox, kunci produksi dan harga yang Anda setujui. Uji alur pembayaran berhasil, gagal, kedaluwarsa dan pemberitahuan berulang. Uji lokal dalam proyek memakai respons tiruan dan tidak membuktikan keberhasilan transaksi langsung. Lihat [Snap Redirect](https://docs.midtrans.com/reference/window-redirection) dan [notifikasi Midtrans](https://docs.midtrans.com/reference/handling-notifications).

## 6. Pengembangan dan validasi

Untuk mengubah aplikasi, pasang seluruh dependensi dan bangun ulang aset.

```sh
npm ci
npm run build
npm test
```

Kode antarmuka ada di src. Server hanya menyajikan aset dari public. Berkas soal digunakan untuk mengisi basis data pertama kali. Mengganti JSON setelah inisialisasi tidak menimpa paket lama. Untuk soal baru gunakan menu Tambah paket dan unduh templat CSV. Jangan menghapus basis data untuk menambah soal. Login dengan satu alamat berbeda menghasilkan akun terpisah. Gunakan prinsip akses minimum untuk cadangan, berkas soal dan kredensial.

# Menerbitkan RuangLatih untuk peserta

Jaga repositori tetap **Private**. Peserta hanya memerlukan tautan situs. Berkas soal di repositori memuat kunci jawaban. Jangan membagikan ZIP, akses GitHub, sandi email atau isi panel rahasia ke peserta.

## 1. Menyiapkan GitHub

Jika proyek telah tersimpan di GitHub, lanjutkan ke langkah 2. Jika Anda menerima ZIP, ekstrak terlebih dahulu. Buat [repositori privat](https://github.com/new) dengan nama **ruanglatih-mandiri**. Pilih **Private**. Gunakan GitHub Desktop atau fitur unggah berkas di GitHub. Unggah isi folder hasil ekstraksi sehingga render.yaml, package.json dan README.md berada di halaman utama repositori. Sertakan semua subfolder. Jangan unggah berkas ZIP sebagai satu berkas, basis data peserta, node_modules, atau .env. Berkas .env.example adalah contoh kosong.

## 2. Menyiapkan server

1. Masuk ke [Render](https://dashboard.render.com/). Pilih **New → Blueprint**. Hubungkan akun GitHub dan berikan akses hanya ke ruanglatih-mandiri.
2. Pilih repositori ini dan cabang yang memuat render.yaml. Konfigurasi menyediakan satu server Node.js di Singapura dan penyimpanan tetap 1 GB di /var/data. Aplikasi otomatis menggunakan URL HTTPS pemberian Render. Jika nama layanan sudah terpakai, ubah name layanan pada render.yaml sebelum menerapkan.
3. Isi nilai di bawah melalui panel Render. Gunakan layanan pengirim email yang mendukung SMTP. Untuk Gmail yang mendukung sandi aplikasi, lihat [panduan Google](https://support.google.com/accounts/answer/185833?hl=id). Gunakan layanan email transaksional untuk pengiriman massal.

| Kolom | Isi |
| --- | --- |
| ADMIN_EMAIL | Alamat email pemilik yang akan mendapat menu Kelola |
| SMTP_HOST | Server pengirim, misalnya smtp.gmail.com |
| SMTP_PORT | 465 untuk TLS atau 587 untuk STARTTLS |
| SMTP_USER | Nama pengguna SMTP atau alamat email pengirim |
| SMTP_PASS | Sandi aplikasi atau kredensial SMTP khusus yang dimasukkan langsung di Render |
| MAIL_FROM | Alamat pengirim terverifikasi yang diizinkan penyedia |

4. Render membuat OTP_SECRET secara otomatis. Jangan memasukkan kredensial ke GitHub. Periksa harga server, penyimpanan dan ketentuan penyedia. **Penerapan ini berbayar.** Konfirmasi penerapan hanya jika biaya disetujui. Tunggu hingga layanan berstatus Live.
5. Buka alamat HTTPS yang ditampilkan Render. Jika mengganti domain, atur APP_ORIGIN ke alamat HTTPS yang baru tanpa garis miring di akhir. Pengaturan ini membatasi alamat utama yang diterima server.
6. Pembaruan dari GitHub berikutnya menggunakan **Manual Deploy** setelah diperiksa. Jika antarmuka diubah, jalankan npm ci, npm run build dan npm test di komputer pengembang. Sertakan hasil kompilasi public/app.js dan public/app.css saat menyimpan perubahan.

## 3. Menguji dan membagikan

- Masuk dengan ADMIN_EMAIL. Pastikan kode tiba di email dan menu Kelola terlihat. Ulangi dengan email peserta lain di jendela privat. Pastikan peserta tidak mempunyai menu Kelola.
- Selesaikan Simulasi Gratis. Periksa skor di Riwayat dan rekap administrator. Periksa kembali data setelah layanan dimulai ulang.
- Buat token uji untuk Paket 1. Pastikan token tidak dapat membuka Paket 2 dan tidak dapat dipakai oleh peserta lain sesudah terikat. Pembayaran otomatis sengaja dinonaktifkan.
- Untuk membagikan simulasi, tambahkan `/?paket=simulasi` di belakang alamat utama situs. Mulai dengan kelompok kecil. Periksa batas permintaan kode saat beberapa peserta masuk serentak, kapasitas penyedia email dan cadangan basis data sebelum menyebarkan tautan lebih luas.
- Jangan menjalankan mode demo di server publik. Data akun, hasil dan token dari situs lama belum dipindahkan. Lihat README.md untuk petunjuk lengkap dan pengaturan cadangan.

Dokumentasi [Render Blueprint](https://render.com/docs/infrastructure-as-code), [penyimpanan permanen](https://render.com/docs/disks) dan [biaya layanan](https://render.com/pricing).

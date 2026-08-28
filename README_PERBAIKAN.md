# SIPAKU — Sistem Informasi Penjadwalan Kuliah

## Menjalankan aplikasi

1. Sesuaikan koneksi database pada `.env`.
2. Jalankan `composer install` jika folder vendor belum tersedia.
3. Jalankan `php artisan key:generate` bila `APP_KEY` masih kosong.
4. Jalankan `php artisan migrate --seed`.
5. Isi `GEMINI_API_KEY` pada `.env` untuk menggunakan rekomendasi AI.
6. Jalankan `php artisan optimize:clear`.
7. Jalankan `php artisan serve`.

## Akun awal

- Sekretaris: `sekretarisTIupgrisba@gmail.com` / `Sekretaris1234`
- Admin: `adminTIupgrisba@gmail.com` / `Admin1234`

Segera ganti password akun setelah berhasil masuk.

## Hak akses

- Sekretaris: mengelola seluruh data master, jadwal, deteksi bentrok, dan rekomendasi AI.
- Admin: melihat, mencari, dan mencetak jadwal kuliah.

## Perbaikan utama

- CRUD Dosen, Mata Kuliah, Kelas, Ruangan, dan Tahun Akademik telah dilengkapi.
- Penyimpanan model, relasi, validasi, pencarian, pagination, dan proteksi data berelasi diperbaiki.
- Route Gemini AI, binding Jadwal, pembaruan Tahun Akademik, dan role pengguna diperbaiki.
- Deteksi bentrok tetap tersedia berbasis aturan meskipun Gemini AI tidak aktif.
- Seluruh antarmuka utama disatukan menggunakan Bootstrap 5 yang responsif.
- File jadwal tidak teratur dapat diunggah dalam format `.xlsx` atau `.csv`.
- Alternatif Gemini AI disimpan pada tabel `impor_jadwals` dan `jadwal_rekomendasis`.
- Hasil rekomendasi dapat diunduh sebagai Excel `.xlsx` atau PDF.
- Jadwal valid dapat diterapkan ke tabel `jadwal_kuliahs` sebagai status `draft`.

## Pembaruan setelah menambahkan impor Gemini AI

Jalankan kembali:

```bash
php artisan migrate
php artisan optimize:clear
```

Pastikan ekstensi `zip` dan `simplexml` aktif pada `php.ini` Laragon agar file `.xlsx` dapat dibaca dan dibuat.

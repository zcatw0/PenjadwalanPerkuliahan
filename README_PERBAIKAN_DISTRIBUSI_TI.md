# Perbaikan Sistem Penjadwalan TI

Versi ini menambahkan Distribusi Mata Kuliah sebagai penghubung seluruh master data: tahun akademik, mata kuliah, sesi, dosen, dan ruangan. Jadwal utama maupun rekomendasi AI sekarang mengacu pada distribusi tersebut.

## Data acuan

- 15 mata kuliah khusus Program Studi TI dari lembar penawaran mata kuliah.
- 8 sesi: 1725A–1725C, 1724A–1724C, dan 1723A–1723B.
- 13 dosen yang mengampu mata kuliah TI.
- 6 ruangan yang dapat digunakan: D410, D411, Lab RPL, Lab MLD, Lab TKJ, dan Lab Institusi.
- 41 distribusi serta 41 jadwal awal dari sheet `Jadwal TI OK Rapi`.
- Mata kuliah silang/MKU, GIS, Ekonomi Digital, Seminar Proposal, dan Skripsi tidak dimasukkan.

Pada file Excel terdapat dua penempatan praktik di Bengkel TI. Keduanya dinormalisasi ke Lab Institusi agar mematuhi ketentuan terbaru bahwa praktik hanya boleh memakai Lab RPL, Lab MLD, Lab TKJ, atau Lab Institusi.

## Aturan sistem

- Teori hanya dapat memakai D410 atau D411.
- Praktik hanya dapat memakai empat laboratorium yang ditetapkan.
- Blok abu-abu pada `Jadwal Lapiak TI OK` disimpan sebagai waktu ruangan tidak tersedia.
- Jadwal hanya berjalan Senin–Jumat pukul 07.30–18.00.
- Slot 2 SKS `10.00–11.40` dipertahankan khusus karena digunakan pada jadwal TI acuan.
- Dosen, sesi, dan ruangan tidak boleh bertumpuk pada tahun akademik yang sama.
- Form jadwal mengambil seluruh pasangan master dari Distribusi Mata Kuliah, sehingga pengguna tidak dapat memasangkan data secara bebas.
- Prompt AI hanya boleh mengatur hari dan waktu; mata kuliah, sesi, kode dosen, serta ruangan tetap mengikuti distribusi.

## Menyiapkan aplikasi

```bash
composer install
npm install
cp .env.example .env
php artisan key:generate
php artisan migrate:fresh --seed
npm run build
php artisan serve
```

Seeder bersifat idempoten dan dapat dijalankan kembali dengan:

```bash
php artisan db:seed
```

## Pengujian

```bash
php artisan test
```

Pengujian tambahan memeriksa jumlah data acuan, pembuangan mata kuliah silang, penolakan blok abu-abu lab, dan ketiadaan bentrok pada jadwal awal.

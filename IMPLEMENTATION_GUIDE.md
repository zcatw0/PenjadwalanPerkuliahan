# 📚 Penjadwalan Kuliah - Feature Implementation Guide

Dokumen ini menjelaskan fitur-fitur baru yang telah diimplementasikan untuk aplikasi Penjadwalan Kuliah.

---

## 🎨 Part 1: Modern UI Design dengan Gradient Theme

### Fitur
- ✅ Gradient background (#2d3956 → #4c85c7) di semua halaman
- ✅ Modern card styling dengan shadow effects
- ✅ Responsive layout menggunakan Bootstrap 5
- ✅ Custom color palette (success, warning, error)
- ✅ Smooth hover effects dan transitions
- ✅ Login page dengan floating animation

### File yang Diupdate
- `tailwind.config.js` - Extended color palette
- `resources/views/layouts/app.blade.php` - Main layout redesign
- `resources/views/auth/login.blade.php` - Login page redesign
- Semua list views dengan consistent styling

---

## 📥 Part 2: Excel Import Feature

### Fitur
- ✅ Bulk import data dari file Excel untuk 5 modul master data
- ✅ Drag & drop file upload interface
- ✅ Automatic duplicate detection
- ✅ Per-row error reporting
- ✅ File validation (xlsx, xls, csv, max 5MB)
- ✅ Format specification guide

### Modul yang Mendukung Excel Import
1. **Dosen** - Columns: Kode Dosen, NIDN, Nama Dosen, Email, No HP
2. **Mata Kuliah** - Columns: Kode MK, Nama MK, SKS, Jenis (T/P/K)
3. **Kelas** - Columns: Kode Kelas, Nama Kelas, Semester, Jumlah Mahasiswa
4. **Ruangan** - Columns: Kode Ruangan, Nama Ruangan, Kapasitas
5. **Tahun Akademik** - Columns: Tahun, Semester (Ganjil/Genap)

### Cara Menggunakan
1. Navigasi ke halaman list modul (misalnya: `/dosen`)
2. Klik tombol "Import Excel"
3. Lihat format specification di sidebar kanan
4. Drag & drop file Excel atau klik "Pilih File"
5. Klik "Upload & Impor"
6. Lihat hasil import dengan success message

### File yang Dibuat/Diupdate
- `app/Traits/HandleExcelImport.php` - Reusable trait untuk Excel handling
- `app/Http/Controllers/*Controller.php` - Updated dengan import methods
- `resources/views/*/import.blade.php` - 5 import views (satu per modul)
- `routes/web.php` - 10 import routes

### API Documentation
Lihat file: `API_DOCUMENTATION.md` untuk detail lengkap

---

## 🔌 Part 3: RESTful JSON API

### Base URL
```
http://127.0.0.1:8000/api/v1
```

### Endpoint Categories

#### A. Dosen Endpoints
```
GET /api/v1/dosen                    # List all dosen
GET /api/v1/dosen/{id}               # Get specific dosen
```

#### B. Mata Kuliah Endpoints
```
GET /api/v1/mata-kuliah              # List all mata kuliah
GET /api/v1/mata-kuliah/{id}         # Get specific mata kuliah
```

#### C. Kelas Endpoints
```
GET /api/v1/kelas                    # List all kelas
GET /api/v1/kelas/{id}               # Get specific kelas
```

#### D. Ruangan Endpoints
```
GET /api/v1/ruangan                  # List all ruangan
GET /api/v1/ruangan/{id}             # Get specific ruangan
```

#### E. Tahun Akademik Endpoints
```
GET /api/v1/tahun-akademik           # List all tahun akademik
GET /api/v1/tahun-akademik/{id}      # Get specific tahun akademik
```

#### F. Jadwal Kuliah Endpoints
```
GET /api/v1/jadwal                   # List all jadwal
GET /api/v1/jadwal/{id}              # Get specific jadwal
GET /api/v1/jadwal/dosen/{dosen_id}  # Get jadwal by dosen
GET /api/v1/jadwal/kelas/{kelas_id}  # Get jadwal by kelas
GET /api/v1/jadwal/ruangan/{ruangan_id}        # Get jadwal by ruangan
GET /api/v1/jadwal/tahun-akademik/{ta_id}     # Get jadwal by tahun akademik
```

### Query Parameters

**Common Parameters:**
- `page` (integer) - Page number for pagination (default: 1)
- `per_page` (integer) - Items per page (default: 15 for master data, 20 for jadwal)

**Search:**
- `search` (string) - Search across key fields

**Filters:**
- `status` (string) - Filter jadwal by status: approved/draft/rejected
- `hari` (string) - Filter jadwal by day: Senin/Selasa/Rabu/Kamis/Jumat/Sabtu
- `jenis` (string) - Filter mata kuliah by type: T/P/K
- `semester` (integer) - Filter kelas by semester (1-14)
- `aktif` (boolean) - Filter tahun akademik by active status
- `kapasitas_min` (integer) - Min room capacity
- `kapasitas_max` (integer) - Max room capacity

### Example Requests

#### Get all dosen (paginated)
```bash
curl "http://127.0.0.1:8000/api/v1/dosen?page=1&per_page=10"
```

#### Search dosen
```bash
curl "http://127.0.0.1:8000/api/v1/dosen?search=budi"
```

#### Get all approved jadwal for specific day
```bash
curl "http://127.0.0.1:8000/api/v1/jadwal?status=approved&hari=Senin"
```

#### Get jadwal for specific dosen
```bash
curl "http://127.0.0.1:8000/api/v1/jadwal/dosen/1"
```

#### Get mata kuliah by type
```bash
curl "http://127.0.0.1:8000/api/v1/mata-kuliah?jenis=T"
```

#### Get rooms with capacity 30-50
```bash
curl "http://127.0.0.1:8000/api/v1/ruangan?kapasitas_min=30&kapasitas_max=50"
```

### Response Format

All endpoints return JSON with consistent format:

```json
{
  "success": true,
  "message": "Daftar data dosen",
  "data": [
    {
      "id": 1,
      "kode_dosen": "DOS001",
      "nidn": "0001234567",
      "nama_dosen": "Dr. Budi Santoso",
      "email": "budi@example.com",
      "no_hp": "081234567890",
      "created_at": "2024-08-14T10:00:00Z",
      "updated_at": "2024-08-14T10:00:00Z"
    }
  ],
  "pagination": {
    "total": 50,
    "per_page": 15,
    "current_page": 1,
    "last_page": 4,
    "from": 1,
    "to": 15
  }
}
```

---

## 🧪 Testing Tools

### 1. Interactive API Tester (Web-based)
**URL:** `http://127.0.0.1:8000/api-tester`

Features:
- Visual interface for testing all endpoints
- Real-time response display
- Pre-configured test buttons
- Works with or without data in database
- Beautiful Bootstrap UI

How to use:
1. Open browser to `http://127.0.0.1:8000/api-tester`
2. Click any test button
3. Response displays in JSON format below

### 2. cURL Testing Script
**File:** `API_TEST.sh`

Example:
```bash
bash API_TEST.sh
```

### 3. JavaScript API Client
**File:** `public/js/api-client.js`

Usage in your code:
```javascript
// Create API client instance
const api = new PenjadwalanKuliahAPI();

// Get all dosen
api.getDosen().then(data => {
  console.log(data);
});

// Search dosen
api.getDosen({ search: 'budi', per_page: 5 }).then(data => {
  console.log(data);
});

// Get jadwal by dosen
api.getJadwalByDosen(1).then(data => {
  console.log(data);
});
```

---

## 📂 File Structure

```
app/
├── Http/
│   └── Controllers/
│       ├── Api/
│       │   ├── DosenApiController.php
│       │   ├── MataKuliahApiController.php
│       │   ├── KelasApiController.php
│       │   ├── RuanganApiController.php
│       │   ├── TahunAkademikApiController.php
│       │   └── JadwalKuliahApiController.php
│       └── [Other controllers with import methods]
├── Traits/
│   └── HandleExcelImport.php
resources/
├── views/
│   ├── layouts/app.blade.php (redesigned)
│   ├── auth/login.blade.php (redesigned)
│   ├── dosen/import.blade.php
│   ├── mata-kuliah/import.blade.php
│   ├── kelas/import.blade.php
│   ├── ruangan/import.blade.php
│   ├── tahun-akademik/import.blade.php
│   └── api-tester.blade.php
routes/
├── api.php (NEW)
└── web.php (updated)
public/
└── js/
    └── api-client.js (NEW)
```

---

## 🚀 Getting Started

### Requirements
- PHP 8.1+
- Laravel 13+
- Composer
- Node.js & npm

### Installation
```bash
# Install dependencies
composer install
npm install

# Build assets
npm run build

# Start server
php artisan serve
```

### First Steps
1. **Access Dashboard:** `http://127.0.0.1:8000/login`
2. **Test Excel Import:** Go to any master data page and click "Import Excel"
3. **Test API:** Visit `http://127.0.0.1:8000/api-tester`
4. **Review API:** Check `API_DOCUMENTATION.md` for all endpoints

---

## 📖 Additional Documentation

- `API_DOCUMENTATION.md` - Complete API reference
- `API_TEST.sh` - Test script examples
- `public/js/api-client.js` - JavaScript client with JSDoc comments

---

## ✨ Summary

**Modern UI:**
- ✅ Gradient theme across entire application
- ✅ Responsive Bootstrap 5 design
- ✅ Professional animations and effects

**Excel Import:**
- ✅ 5 modules with bulk import capability
- ✅ Drag & drop interface
- ✅ Automatic validation and error reporting
- ✅ Reusable trait pattern for scalability

**JSON API:**
- ✅ 6 controller endpoints (each with list + detail)
- ✅ 4 additional filtered jadwal endpoints
- ✅ Full search and filter support
- ✅ Consistent response format
- ✅ Interactive web tester
- ✅ JavaScript client library

---

## 🎯 What's Next?

**Optional Enhancements:**
1. Add authentication to API (Sanctum or passport)
2. Implement API rate limiting
3. Add GraphQL endpoint alternative
4. Create mobile app client using API
5. Add webhook support for external integrations
6. Implement API versioning (v2, v3, etc.)
7. Add OpenAPI/Swagger documentation

---

**Last Updated:** August 14, 2024
**Version:** 2.0 (UI + Excel Import + JSON API)

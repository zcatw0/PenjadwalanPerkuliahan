# API Documentation - Penjadwalan Kuliah

## Base URL
```
http://localhost:8000/api/v1
```

## Response Format
Semua endpoint mengembalikan JSON response dengan struktur berikut:
```json
{
  "success": true,
  "message": "Deskripsi respons",
  "data": {},
  "pagination": {
    "total": 100,
    "per_page": 15,
    "current_page": 1,
    "last_page": 7,
    "from": 1,
    "to": 15
  }
}
```

---

## 1. DOSEN Endpoints

### List Semua Dosen
```
GET /api/v1/dosen
```

**Query Parameters:**
- `search` (string) - Cari berdasarkan nama, kode, atau email
- `per_page` (integer) - Items per halaman (default: 15)
- `page` (integer) - Nomor halaman

**Example:**
```
GET /api/v1/dosen?search=budi&per_page=10&page=1
```

**Response:**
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
      "created_at": "2024-08-14T10:00:00.000000Z",
      "updated_at": "2024-08-14T10:00:00.000000Z"
    }
  ],
  "pagination": {...}
}
```

---

### Detail Dosen
```
GET /api/v1/dosen/{id}
```

**Example:**
```
GET /api/v1/dosen/1
```

**Response:**
```json
{
  "success": true,
  "message": "Detail data dosen",
  "data": {
    "id": 1,
    "kode_dosen": "DOS001",
    "nidn": "0001234567",
    "nama_dosen": "Dr. Budi Santoso",
    "email": "budi@example.com",
    "no_hp": "081234567890",
    "jadwalKuliahs": [
      {
        "id": 5,
        "hari": "Senin",
        "jam_mulai": "08:00",
        "jam_selesai": "09:30",
        "status": "approved"
      }
    ]
  }
}
```

---

## 2. MATA KULIAH Endpoints

### List Semua Mata Kuliah
```
GET /api/v1/mata-kuliah
```

**Query Parameters:**
- `search` (string) - Cari berdasarkan nama atau kode
- `jenis` (string) - Filter by type (T/P/K)
- `per_page` (integer) - Items per halaman (default: 15)

**Example:**
```
GET /api/v1/mata-kuliah?jenis=T&per_page=10
```

---

### Detail Mata Kuliah
```
GET /api/v1/mata-kuliah/{id}
```

---

## 3. KELAS Endpoints

### List Semua Kelas
```
GET /api/v1/kelas
```

**Query Parameters:**
- `search` (string) - Cari berdasarkan nama atau kode
- `semester` (integer) - Filter by semester (1-14)
- `per_page` (integer) - Items per halaman (default: 15)

**Example:**
```
GET /api/v1/kelas?semester=2&per_page=10
```

---

### Detail Kelas
```
GET /api/v1/kelas/{id}
```

---

## 4. RUANGAN Endpoints

### List Semua Ruangan
```
GET /api/v1/ruangan
```

**Query Parameters:**
- `search` (string) - Cari berdasarkan nama atau kode
- `kapasitas_min` (integer) - Minimum capacity
- `kapasitas_max` (integer) - Maximum capacity
- `per_page` (integer) - Items per halaman (default: 15)

**Example:**
```
GET /api/v1/ruangan?kapasitas_min=30&kapasitas_max=50
```

---

### Detail Ruangan
```
GET /api/v1/ruangan/{id}
```

---

## 5. TAHUN AKADEMIK Endpoints

### List Semua Tahun Akademik
```
GET /api/v1/tahun-akademik
```

**Query Parameters:**
- `aktif` (boolean) - Filter by active status (true/false)
- `per_page` (integer) - Items per halaman (default: 15)

**Example:**
```
GET /api/v1/tahun-akademik?aktif=true
```

---

### Detail Tahun Akademik
```
GET /api/v1/tahun-akademik/{id}
```

---

## 6. JADWAL KULIAH Endpoints

### List Semua Jadwal Kuliah
```
GET /api/v1/jadwal
```

**Query Parameters:**
- `status` (string) - Filter by status (approved/draft/rejected)
- `hari` (string) - Filter by day (Senin/Selasa/Rabu/Kamis/Jumat/Sabtu)
- `per_page` (integer) - Items per halaman (default: 20)

**Example:**
```
GET /api/v1/jadwal?status=approved&hari=Senin&per_page=20
```

**Response:**
```json
{
  "success": true,
  "message": "Daftar jadwal kuliah",
  "data": [
    {
      "id": 5,
      "dosen_id": 1,
      "mata_kuliah_id": 3,
      "kelas_id": 2,
      "ruangan_id": 4,
      "tahun_akademik_id": 1,
      "hari": "Senin",
      "jam_mulai": "08:00",
      "jam_selesai": "09:30",
      "status": "approved",
      "dosen": {
        "id": 1,
        "nama_dosen": "Dr. Budi Santoso",
        "kode_dosen": "DOS001"
      },
      "mataKuliah": {
        "id": 3,
        "nama_mk": "Web Programming",
        "kode_mk": "TI201",
        "sks": 3
      },
      "kelas": {
        "id": 2,
        "nama_kelas": "TI-2A",
        "kode_kelas": "TI2A"
      },
      "ruangan": {
        "id": 4,
        "nama_ruangan": "Lab Komputer 1",
        "kode_ruangan": "LC01",
        "kapasitas": 40
      },
      "tahunAkademik": {
        "id": 1,
        "tahun": "2024/2025",
        "semester": "Ganjil",
        "aktif": true
      }
    }
  ],
  "pagination": {...}
}
```

---

### Detail Jadwal Kuliah
```
GET /api/v1/jadwal/{id}
```

---

### Jadwal Kuliah by Dosen
```
GET /api/v1/jadwal/dosen/{dosen_id}
```

**Query Parameters:**
- `status` (string) - Filter by status
- `per_page` (integer) - Items per halaman (default: 20)

**Example:**
```
GET /api/v1/jadwal/dosen/1?status=approved
```

---

### Jadwal Kuliah by Kelas
```
GET /api/v1/jadwal/kelas/{kelas_id}
```

**Query Parameters:**
- `status` (string) - Filter by status
- `per_page` (integer) - Items per halaman (default: 20)

**Example:**
```
GET /api/v1/jadwal/kelas/2
```

---

### Jadwal Kuliah by Ruangan
```
GET /api/v1/jadwal/ruangan/{ruangan_id}
```

**Query Parameters:**
- `status` (string) - Filter by status
- `per_page` (integer) - Items per halaman (default: 20)

**Example:**
```
GET /api/v1/jadwal/ruangan/4
```

---

### Jadwal Kuliah by Tahun Akademik
```
GET /api/v1/jadwal/tahun-akademik/{tahun_akademik_id}
```

**Query Parameters:**
- `status` (string) - Filter by status
- `per_page` (integer) - Items per halaman (default: 20)

**Example:**
```
GET /api/v1/jadwal/tahun-akademik/1
```

---

## Contoh Penggunaan dengan cURL

### Get all dosen
```bash
curl -X GET "http://localhost:8000/api/v1/dosen" \
  -H "Accept: application/json"
```

### Search dosen
```bash
curl -X GET "http://localhost:8000/api/v1/dosen?search=budi" \
  -H "Accept: application/json"
```

### Get jadwal by dosen
```bash
curl -X GET "http://localhost:8000/api/v1/jadwal/dosen/1?status=approved" \
  -H "Accept: application/json"
```

### Get jadwal by kelas
```bash
curl -X GET "http://localhost:8000/api/v1/jadwal/kelas/2" \
  -H "Accept: application/json"
```

---

## Status Codes
- `200` - Success
- `404` - Resource not found
- `422` - Validation error
- `500` - Server error

---

## Notes
- Semua endpoint menggunakan pagination kecuali jika diubah
- Data relationships di-load secara otomatis pada detail endpoints
- Search dan filter bersifat case-insensitive
- Semua waktu (timestamp) dalam format UTC ISO 8601

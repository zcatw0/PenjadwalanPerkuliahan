#!/bin/bash

# API Testing with cURL
# Base URL
BASE_URL="http://127.0.0.1:8000/api/v1"

echo "========================================="
echo "Testing Penjadwalan Kuliah API"
echo "========================================="
echo ""

# Test 1: Get all dosen
echo "[1] Get All Dosen"
echo "URL: $BASE_URL/dosen"
curl -s "$BASE_URL/dosen" | json_pp
echo ""
echo ""

# Test 2: Search dosen
echo "[2] Search Dosen"
echo "URL: $BASE_URL/dosen?search=budi"
curl -s "$BASE_URL/dosen?search=budi" | json_pp
echo ""
echo ""

# Test 3: Get all mata kuliah
echo "[3] Get All Mata Kuliah"
echo "URL: $BASE_URL/mata-kuliah"
curl -s "$BASE_URL/mata-kuliah" | json_pp
echo ""
echo ""

# Test 4: Get mata kuliah with filter
echo "[4] Get Mata Kuliah by Type"
echo "URL: $BASE_URL/mata-kuliah?jenis=T"
curl -s "$BASE_URL/mata-kuliah?jenis=T" | json_pp
echo ""
echo ""

# Test 5: Get all kelas
echo "[5] Get All Kelas"
echo "URL: $BASE_URL/kelas"
curl -s "$BASE_URL/kelas" | json_pp
echo ""
echo ""

# Test 6: Get all ruangan
echo "[6] Get All Ruangan"
echo "URL: $BASE_URL/ruangan"
curl -s "$BASE_URL/ruangan" | json_pp
echo ""
echo ""

# Test 7: Get all tahun akademik
echo "[7] Get All Tahun Akademik"
echo "URL: $BASE_URL/tahun-akademik"
curl -s "$BASE_URL/tahun-akademik" | json_pp
echo ""
echo ""

# Test 8: Get all jadwal kuliah
echo "[8] Get All Jadwal Kuliah"
echo "URL: $BASE_URL/jadwal"
curl -s "$BASE_URL/jadwal" | json_pp
echo ""
echo ""

# Test 9: Get jadwal by status
echo "[9] Get Jadwal Kuliah by Status"
echo "URL: $BASE_URL/jadwal?status=approved"
curl -s "$BASE_URL/jadwal?status=approved" | json_pp
echo ""
echo ""

echo "========================================="
echo "Testing Complete!"
echo "========================================="

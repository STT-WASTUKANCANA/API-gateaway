@echo off
REM SIMAK API Test Script
REM Pastikan server sudah running di http://localhost:3000

echo ================================
echo SIMAK API Testing
echo ================================
echo.

echo [1] Testing Health Check...
curl -s http://localhost:3000/health
echo.
echo.

echo [2] Testing List Mahasiswa...
curl -s "http://localhost:3000/mahasiswa?page=1&limit=5"
echo.
echo.

echo [3] Testing Search Mahasiswa...
curl -s "http://localhost:3000/mahasiswa?search=Andi"
echo.
echo.

echo [4] Testing Get Mahasiswa by ID (id=1)...
curl -s http://localhost:3000/mahasiswa/1
echo.
echo.

echo [5] Testing List Riwayat PT (mahasiswa id=1)...
curl -s http://localhost:3000/mahasiswa/1/pt
echo.
echo.

echo [6] Testing Get Riwayat PT by ID (id=101)...
curl -s http://localhost:3000/mahasiswa_pt/101
echo.
echo.

echo ================================
echo Testing Complete!
echo ================================
echo.
echo Untuk test CREATE, UPDATE, DELETE gunakan:
echo - Postman Collection: SIMAK_API.postman_collection.json
echo - Atau curl dengan method POST/PUT/DELETE
echo.

pause

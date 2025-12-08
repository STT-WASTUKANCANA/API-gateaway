@echo off
echo ====================================
echo  SIMAK API - Test Suite
echo ====================================
echo.

set API_URL=http://localhost:8080

echo [TEST 1] Health Check
echo.
curl -s %API_URL%/health
echo.
echo.

echo [TEST 2] Student Service Health
echo.
curl -s %API_URL%/health/student
echo.
echo.

echo [TEST 3] HRM Service Health
echo.
curl -s %API_URL%/health/hrm
echo.
echo.

echo [TEST 4] Create Student
echo.
curl -s -X POST %API_URL%/api/v1/students ^
  -H "Content-Type: application/json" ^
  -d "{\"nama_mahasiswa\":\"Test Student\",\"jenis_kelamin\":\"L\",\"tempat_lahir\":\"Jakarta\",\"tanggal_lahir\":\"2005-01-15\",\"id_agama\":1,\"nik\":\"3201011501050001\",\"email_pribadi\":\"test.student@example.com\",\"telepon_seluler\":\"081234567890\"}"
echo.
echo.

echo [TEST 5] Get All Students
echo.
curl -s "%API_URL%/api/v1/students?page=1&page_size=5"
echo.
echo.

echo [TEST 6] Get Student by ID
echo.
curl -s %API_URL%/api/v1/students/1
echo.
echo.

echo [TEST 7] Create Dosen
echo.
curl -s -X POST %API_URL%/api/v1/dosen ^
  -H "Content-Type: application/json" ^
  -d "{\"nidn\":\"0101019001\",\"nama_dosen\":\"Dr. Test Lecturer\",\"gelar_depan\":\"Dr.\",\"gelar_belakang\":\"M.Kom\",\"jenis_kelamin\":\"L\",\"tempat_lahir\":\"Bandung\",\"tanggal_lahir\":\"1990-01-01\",\"id_agama\":1,\"nik\":\"3201011901900001\",\"email_institusi\":\"test.lecturer@kampus.ac.id\",\"telepon_seluler\":\"081234567891\"}"
echo.
echo.

echo [TEST 8] Get All Dosen
echo.
curl -s "%API_URL%/api/v1/dosen?page=1&page_size=5"
echo.
echo.

echo [TEST 9] Get Dosen by ID
echo.
curl -s %API_URL%/api/v1/dosen/1
echo.
echo.

echo ====================================
echo  Tests Completed!
echo ====================================
pause

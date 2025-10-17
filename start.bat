@echo off
echo ========================================
echo SIMAK API - Setup dan Jalankan
echo ========================================
echo.

echo [1/4] Menginstall dependencies...
call npm install
if %errorlevel% neq 0 (
    echo Error: Gagal install dependencies!
    pause
    exit /b 1
)
echo Dependencies berhasil diinstall!
echo.

echo [2/4] Cek file .env...
if not exist ".env" (
    echo File .env tidak ditemukan. Membuat dari template...
    copy .env.example .env
    echo.
    echo PENTING: Edit file .env dengan konfigurasi MySQL Anda!
    echo.
    notepad .env
)
echo.

echo [3/4] Catatan Database Setup:
echo Pastikan Anda sudah mengimport database:
echo   mysql -u root -p ^< sql/schema.sql
echo.
pause

echo [4/4] Menjalankan server...
echo.
call npm run dev

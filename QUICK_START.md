# 🚀 Quick Start Guide - SIMAK API

## Langkah 1: Setup Environment (2 menit)

1. **Copy environment template:**
   ```bash
   copy .env.example .env
   ```

2. **Edit file `.env`:**
   ```env
   DB_HOST=localhost
   DB_PORT=3306
   DB_USER=root
   DB_PASSWORD=your_password  # Ganti dengan password MySQL Anda
   DB_NAME=simak_api
   PORT=3000
   ```

## Langkah 2: Install Dependencies (1 menit)

```bash
npm install
```

## Langkah 3: Setup Database (2 menit)

**Option 1: Via Command Line**
```bash
mysql -u root -p < sql/schema.sql
```

**Option 2: Via MySQL Workbench/phpMyAdmin**
- Import file `sql/schema.sql`
- Database `simak_api` akan otomatis dibuat
- Termasuk 5 data mahasiswa dan 5 riwayat PT dummy

## Langkah 4: Jalankan Server (1 menit)

```bash
npm run dev
```

Server akan berjalan di: **http://localhost:3000**

## Langkah 5: Test API (2 menit)

### Option A: Via Browser
Buka: http://localhost:3000/health

Harusnya muncul:
```json
{"ok": true}
```

### Option B: Via Test Script
```bash
test-api.bat
```

### Option C: Via Postman
1. Import file: `SIMAK_API.postman_collection.json`
2. Klik "Import" di Postman
3. Pilih file collection
4. Test semua endpoint yang tersedia

### Option D: Via Curl Manual

**Health Check:**
```bash
curl http://localhost:3000/health
```

**List Mahasiswa:**
```bash
curl http://localhost:3000/mahasiswa
```

**Get Mahasiswa by ID:**
```bash
curl http://localhost:3000/mahasiswa/1
```

**Create Mahasiswa (PowerShell):**
```powershell
$body = @{
    nm_pd = "Test User"
    jk = "L"
    nik = "3276080800000008"
    nisn = "1234567897"
    tgl_lahir = "2003-01-15"
    npwp = ""
    kecamatan = ""
    kabupaten = ""
    golongandarah = ""
    nik_ayah = ""
    nik_ibu = ""
    tpt_lahir_ayah = ""
    tpt_lahir_ibu = ""
    pekerjaan_ayah = ""
    pekerjaan_ibu = ""
    alamat_ayah = ""
    alamat_ibu = ""
    rt_ayah = ""
    rw_ayah = ""
    kode_pos_ayah = ""
    rt_ibu = ""
    rw_ibu = ""
    kode_pos_ibu = ""
    size = ""
    facebook = ""
    instagram = ""
} | ConvertTo-Json

Invoke-RestMethod -Uri "http://localhost:3000/mahasiswa" -Method POST -Body $body -ContentType "application/json"
```

## ✅ Verification Checklist

- [ ] File `.env` sudah dibuat dan diisi
- [ ] Dependencies sudah terinstall (`node_modules` folder ada)
- [ ] Database `simak_api` sudah dibuat
- [ ] Tabel `mahasiswa` dan `mahasiswa_pt` sudah ada
- [ ] Server berjalan tanpa error
- [ ] Health check return `{"ok": true}`
- [ ] API endpoints return data mahasiswa

## 🎯 API Endpoints Ready to Use

### Mahasiswa
- `GET /mahasiswa` - List semua mahasiswa
- `GET /mahasiswa/:id` - Detail mahasiswa
- `POST /mahasiswa` - Tambah mahasiswa
- `PUT /mahasiswa/:id` - Update mahasiswa
- `DELETE /mahasiswa/:id` - Hapus mahasiswa

### Mahasiswa PT
- `GET /mahasiswa/:id/pt` - List riwayat PT
- `GET /mahasiswa_pt/:id` - Detail riwayat PT
- `POST /mahasiswa/:id/pt` - Tambah riwayat PT
- `PUT /mahasiswa_pt/:id` - Update riwayat PT
- `DELETE /mahasiswa_pt/:id` - Hapus riwayat PT

## 📚 Dokumentasi Lengkap

Lihat file `README.md` untuk:
- Penjelasan detail setiap endpoint
- Contoh request & response
- Validasi data
- Error handling
- Troubleshooting

## 🆘 Troubleshooting

### Server tidak bisa connect ke database
```
Error: connect ECONNREFUSED
```
**Solusi:**
- Cek MySQL server sudah berjalan
- Cek username/password di `.env`
- Cek database `simak_api` sudah dibuat

### Error ER_BAD_DB_ERROR
```
Error: Unknown database 'simak_api'
```
**Solusi:**
```bash
mysql -u root -p < sql/schema.sql
```

### Port 3000 sudah digunakan
```
Error: listen EADDRINUSE: address already in use :::3000
```
**Solusi:**
- Ubah PORT di file `.env` menjadi port lain (misal 3001)
- Atau matikan aplikasi yang menggunakan port 3000

## 🎉 Selamat!

API Anda sekarang sudah berjalan dan siap digunakan!

Untuk pengembangan lebih lanjut, baca:
- `README.md` - Dokumentasi lengkap
- `UPDATE_SUMMARY.md` - Ringkasan perubahan
- Code di folder `src/` - Clean & well-documented

**Happy Coding! 🚀**

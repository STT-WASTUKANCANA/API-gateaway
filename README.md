# SIMAK API - Sistem Informasi Akademik

API Gateway untuk sistem informasi akademik mahasiswa menggunakan Node.js, Express, dan MySQL.

## 📋 Daftar Isi

- [Fitur](#fitur)
- [Teknologi](#teknologi)
- [Struktur Proyek](#struktur-proyek)
- [Instalasi](#instalasi)
- [Konfigurasi](#konfigurasi)
- [Database Setup](#database-setup)
- [Menjalankan Aplikasi](#menjalankan-aplikasi)
- [API Endpoints](#api-endpoints)
- [Contoh Request](#contoh-request)
- [Error Handling](#error-handling)

## ✨ Fitur

- ✅ CRUD Mahasiswa
- ✅ CRUD Riwayat Mahasiswa PT (Perguruan Tinggi)
- ✅ **Swagger UI Documentation** - Interactive API documentation
- ✅ Validasi input menggunakan Joi
- ✅ Pagination untuk list data
- ✅ Search mahasiswa by nama atau NIK
- ✅ Foreign key constraint dengan cascade delete
- ✅ Error handling terpusat
- ✅ Support environment variables

## 🛠 Teknologi

- **Node.js** (v18+)
- **Express.js** v5.1.0 - Web framework
- **MySQL2** v3.11.0 - Database driver dengan Promise support
- **Joi** v17.13.3 - Validasi schema
- **dotenv** v16.4.5 - Environment configuration
- **Swagger UI Express** v5.0.0 - Interactive API documentation
- **Swagger JSDoc** v6.2.8 - Generate OpenAPI specs from JSDoc

## 📁 Struktur Proyek

```
api_gateaway/
├── sql/
│   ├── schema.sql           # DDL dan data dummy
│   └── wastudig_simak.sql  # Dump database asli
├── src/
│   ├── app.js              # Entry point aplikasi
│   ├── db.js               # Konfigurasi database pool
│   ├── swagger.js          # Konfigurasi Swagger/OpenAPI
│   ├── validators.js       # Schema validasi Joi
│   ├── middleware/
│   │   └── error.js        # Error handling middleware
│   ├── routes/
│   │   ├── mahasiswa.js    # Routes untuk mahasiswa
│   │   └── mahasiswa_pt.js # Routes untuk riwayat PT
│   └── utils/
│       └── pagination.js   # Utility pagination
├── .env                    # Environment variables (jangan commit!)
├── .env.example            # Template environment variables
├── package.json
└── README.md
```

## 🚀 Instalasi

### 1. Clone atau Download Project

```bash
cd c:\File\Backend\api_gateaway
```

### 2. Install Dependencies

```bash
npm install
```

## ⚙️ Konfigurasi

Edit file `.env` sesuai dengan konfigurasi database Anda:

```env
# Database Configuration
DB_HOST=localhost
DB_PORT=3306
DB_USER=root
DB_PASSWORD=your_password_here
DB_NAME=simak_api

# Server Configuration
PORT=3000
NODE_ENV=development
```

## 🗄️ Database Setup

### 1. Import Schema

Jalankan file SQL untuk membuat database dan tabel:

```bash
mysql -u root -p < sql/schema.sql
```

Atau import manual melalui MySQL client:

```sql
source c:/File/Backend/api_gateaway/sql/schema.sql;
```

### 2. Struktur Database

Database `simak_api` memiliki 2 tabel utama:

#### Tabel `mahasiswa`
- **Primary Key**: `id_pd` (INT, AUTO_INCREMENT)
- Berisi data pribadi mahasiswa
- 5 data dummy sudah ter-insert

#### Tabel `mahasiswa_pt`
- **Primary Key**: `id_reg_pd` (INT, AUTO_INCREMENT)
- **Foreign Key**: `id_pd` → `mahasiswa(id_pd)` ON DELETE CASCADE
- Berisi riwayat pendidikan mahasiswa di perguruan tinggi
- 5 data dummy sudah ter-insert

## ▶️ Menjalankan Aplikasi

### Development Mode

```bash
npm run dev
```

### Production Mode

```bash
npm start
```

Server akan berjalan di: `http://localhost:3000`

### 🎯 Swagger UI Documentation

**Akses dokumentasi API interaktif:**
```
http://localhost:3000/api-docs
```

**Fitur Swagger UI:**
- 📚 Dokumentasi lengkap semua endpoints
- 🧪 Testing API langsung dari browser
- 📋 Schema validation & examples
- 🔄 Try it out untuk setiap endpoint
- 📥 Download OpenAPI spec: `http://localhost:3000/api-docs.json`

**Swagger UI adalah alternatif Postman yang built-in!**

### Health Check

```bash
curl http://localhost:3000/health
```

Response:
```json
{
  "ok": true
}
```

## 📡 API Endpoints

**💡 Lihat dokumentasi lengkap & interaktif di: http://localhost:3000/api-docs**

### Mahasiswa Endpoints

| Method | Endpoint | Deskripsi |
|--------|----------|-----------|
| GET | `/mahasiswa` | List semua mahasiswa (dengan pagination & search) |
| GET | `/mahasiswa/:id_pd` | Detail mahasiswa by ID |
| POST | `/mahasiswa` | Tambah mahasiswa baru |
| PUT | `/mahasiswa/:id_pd` | Update data mahasiswa |
| DELETE | `/mahasiswa/:id_pd` | Hapus mahasiswa (cascade ke riwayat PT) |

### Mahasiswa PT Endpoints

| Method | Endpoint | Deskripsi |
|--------|----------|-----------|
| GET | `/mahasiswa/:id_pd/pt` | List riwayat PT per mahasiswa |
| GET | `/mahasiswa_pt/:id_reg_pd` | Detail riwayat PT by ID |
| POST | `/mahasiswa/:id_pd/pt` | Tambah riwayat PT untuk mahasiswa |
| PUT | `/mahasiswa_pt/:id_reg_pd` | Update riwayat PT |
| DELETE | `/mahasiswa_pt/:id_reg_pd` | Hapus riwayat PT |

## 📝 Contoh Request

### 1. List Mahasiswa dengan Pagination & Search

```bash
GET /mahasiswa?search=Andi&page=1&limit=10
```

Response:
```json
{
  "data": [
    {
      "id_pd": 1,
      "nm_pd": "Andi Saputra",
      "jk": "L",
      "tgl_lahir": "2000-05-12T00:00:00.000Z",
      "nipd": "2018123456",
      "id_sms": 11,
      "status": 0
    }
  ],
  "page": 1,
  "limit": 10,
  "total": 1
}
```

### 2. Detail Mahasiswa

```bash
GET /mahasiswa/1
```

Response:
```json
{
  "id_pd": 1,
  "nm_pd": "Andi Saputra",
  "jk": "L",
  "nisn": "1234567890",
  "nik": "3276010100000001",
  "tmpt_lahir": "Bandung",
  "tgl_lahir": "2000-05-12T00:00:00.000Z",
  "email": "andi@example.com",
  "riwayat_pt": [
    {
      "id_reg_pd": 101,
      "id_pd": 1,
      "nipd": "2018123456",
      "tgl_masuk_sp": "2018-09-01T00:00:00.000Z",
      "status": 0
    }
  ]
}
```

### 3. Tambah Mahasiswa Baru

```bash
POST /mahasiswa
Content-Type: application/json

{
  "nm_pd": "Budi Santoso",
  "jk": "L",
  "nik": "3276060600000006",
  "nisn": "1234567895",
  "tmpt_lahir": "Jakarta",
  "tgl_lahir": "2001-06-15",
  "id_agama": 1,
  "email": "budi@example.com",
  "npwp": "12.345.678.9-012.000",
  "kecamatan": "Menteng",
  "kabupaten": "Jakarta Pusat",
  "golongandarah": "O",
  "nik_ayah": "3276016500000001",
  "nik_ibu": "3276016700000002",
  "tpt_lahir_ayah": "Jakarta",
  "tpt_lahir_ibu": "Jakarta",
  "pekerjaan_ayah": "Wiraswasta",
  "pekerjaan_ibu": "Ibu Rumah Tangga",
  "alamat_ayah": "Jl. Test No.1",
  "alamat_ibu": "Jl. Test No.2",
  "rt_ayah": "001",
  "rw_ayah": "002",
  "kode_pos_ayah": "10310",
  "rt_ibu": "001",
  "rw_ibu": "002",
  "kode_pos_ibu": "10310",
  "size": "M",
  "facebook": "facebook.com/budi",
  "instagram": "instagram.com/budi"
}
```

Response: `201 Created`
```json
{
  "id_pd": 6,
  "nm_pd": "Budi Santoso",
  "jk": "L",
  ...
}
```

### 4. Update Mahasiswa

```bash
PUT /mahasiswa/1
Content-Type: application/json

{
  "email": "andi.new@example.com",
  "telepon_seluler": "0811111112"
}
```

Response: `200 OK`
```json
{
  "id_pd": 1,
  "nm_pd": "Andi Saputra",
  "email": "andi.new@example.com",
  ...
}
```

### 5. Tambah Riwayat PT

```bash
POST /mahasiswa/1/pt
Content-Type: application/json

{
  "nipd": "2024123456",
  "id_feeder": "FEED-NEW-001",
  "id_sms": 11,
  "id_sp": 1,
  "tgl_masuk_sp": "2024-09-01",
  "id_jns_daftar": 1,
  "status": 0,
  "email_studen": "student@university.ac.id",
  "kode_pendaftaran": "PD999"
}
```

Response: `201 Created`
```json
{
  "id_reg_pd": 106,
  "id_pd": 1,
  "nipd": "2024123456",
  ...
}
```

### 6. List Riwayat PT per Mahasiswa

```bash
GET /mahasiswa/1/pt?page=1&limit=10
```

Response:
```json
{
  "data": [
    {
      "id_reg_pd": 101,
      "id_pd": 1,
      "nipd": "2018123456",
      "tgl_masuk_sp": "2018-09-01T00:00:00.000Z",
      "status": 0
    }
  ],
  "page": 1,
  "limit": 10,
  "total": 1
}
```

### 7. Delete Mahasiswa (Cascade Delete)

```bash
DELETE /mahasiswa/5
```

Response: `200 OK`
```json
{
  "message": "Mahasiswa terhapus"
}
```

**Note**: Semua riwayat PT yang terkait dengan mahasiswa ini juga akan terhapus otomatis (CASCADE).

## ❌ Error Handling

### Format Error Response

```json
{
  "message": "Error message here",
  "details": [
    // Detail validasi (jika ada)
  ]
}
```

### HTTP Status Codes

- `200` - OK (Success)
- `201` - Created (Resource created successfully)
- `400` - Bad Request (Invalid input/validation error)
- `404` - Not Found (Resource not found)
- `409` - Conflict (Duplicate entry, e.g., NIPD sudah ada)
- `500` - Internal Server Error

### Contoh Error Validasi

Request:
```bash
POST /mahasiswa
Content-Type: application/json

{
  "nm_pd": "Test",
  "nik": "123" // NIK harus 16 karakter
}
```

Response: `400 Bad Request`
```json
{
  "message": "Validasi gagal",
  "details": [
    {
      "message": "\"nik\" length must be 16 characters long",
      "path": ["nik"],
      "type": "string.length"
    },
    {
      "message": "\"nisn\" is required",
      "path": ["nisn"],
      "type": "any.required"
    }
  ]
}
```

## 🔍 Query Parameters

### Pagination

| Parameter | Type | Default | Deskripsi |
|-----------|------|---------|-----------|
| `page` | Integer | 1 | Halaman yang diminta |
| `limit` | Integer | 10 | Jumlah data per halaman (max: 100) |

### Search (Mahasiswa)

| Parameter | Type | Deskripsi |
|-----------|------|-----------|
| `search` | String | Cari berdasarkan nama atau NIK mahasiswa |

Contoh:
```bash
GET /mahasiswa?search=Andi&page=1&limit=20
```

## 🔐 Validasi Data

### Mahasiswa Schema

| Field | Type | Required | Validasi |
|-------|------|----------|----------|
| nm_pd | String | ✅ | Max 50 karakter |
| jk | String | ❌ | 'L' atau 'P', default: 'L' |
| nik | String | ✅ | Tepat 16 karakter |
| nisn | String | ✅ | Tepat 10 karakter |
| tgl_lahir | Date | ✅ | Format ISO (YYYY-MM-DD) |
| email | String | ❌ | Format email valid, max 50 |

### Mahasiswa PT Schema

| Field | Type | Required | Validasi |
|-------|------|----------|----------|
| nipd | String | ✅ | Max 18 karakter |
| id_feeder | String | ✅ | Max 255 karakter |
| tgl_masuk_sp | Date | ❌ | Format ISO |
| status | Integer | ❌ | 0-4 (0=default, 1=Aktif, 2=Mundur, 3=DO, 4=Lulus) |
| email_studen | String | ❌ | Format email valid |

## 📦 Dependencies

```json
{
  "dotenv": "^16.4.5",              // Environment configuration
  "express": "^5.1.0",              // Web framework
  "joi": "^17.13.3",                // Validation
  "mysql2": "^3.11.0",              // MySQL driver
  "swagger-ui-express": "^5.0.0",   // Swagger UI
  "swagger-jsdoc": "^6.2.8"         // OpenAPI spec generator
}
```

## 🎨 Cara Menggunakan Swagger UI

1. **Jalankan server:**
   ```bash
   npm run dev
   ```

2. **Buka browser dan akses:**
   ```
   http://localhost:3000/api-docs
   ```

3. **Testing API dari Swagger:**
   - Klik endpoint yang ingin dicoba
   - Klik tombol "Try it out"
   - Isi parameter/body yang diperlukan
   - Klik "Execute"
   - Lihat response langsung di browser

4. **Keuntungan Swagger UI:**
   - ✅ Tidak perlu install Postman
   - ✅ Dokumentasi selalu up-to-date
   - ✅ Bisa dibagikan via URL
   - ✅ Interactive & user-friendly
   - ✅ Support semua HTTP methods

## 🐛 Troubleshooting

### Error: Cannot connect to MySQL

**Solusi:**
1. Pastikan MySQL server sudah berjalan
2. Cek konfigurasi di file `.env`
3. Pastikan user dan password benar
4. Pastikan database `simak_api` sudah dibuat

### Error: ER_DUP_ENTRY

**Solusi:**
- NIPD sudah digunakan, gunakan NIPD yang berbeda

### Error: Foreign key constraint fails

**Solusi:**
- Pastikan `id_pd` mahasiswa yang direferensikan ada di tabel mahasiswa

## 📄 License

ISC

## 👨‍💻 Developer

Developed with ❤️ for SIMAK System

---

**Last Updated**: October 17, 2025

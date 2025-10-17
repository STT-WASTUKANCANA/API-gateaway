# 📚 Swagger UI Documentation Guide

## Apa itu Swagger UI?

Swagger UI adalah **dokumentasi API interaktif** yang memungkinkan Anda untuk:
- 📖 Membaca dokumentasi API dalam format visual
- 🧪 Test API langsung dari browser tanpa Postman
- 📋 Melihat request/response schema
- ✅ Validasi input secara otomatis

## 🚀 Cara Mengakses

### 1. Jalankan Server

```bash
npm run dev
```

Server akan menampilkan:
```
SIMAK API running on http://localhost:3000
Swagger UI available at http://localhost:3000/api-docs
```

### 2. Buka Browser

Akses URL berikut:
```
http://localhost:3000/api-docs
```

## 🎯 Fitur Swagger UI

### 1. **Dokumentasi Lengkap**
- Semua 10 endpoints terdokumentasi
- Deskripsi lengkap setiap endpoint
- Request/response examples
- Parameter & schema validation

### 2. **Interactive Testing**
- Tombol "Try it out" untuk test langsung
- Form input untuk parameters
- JSON editor untuk request body
- Real-time response display

### 3. **Organized by Tags**
- **Health** - Health check endpoint
- **Mahasiswa** - CRUD mahasiswa
- **Mahasiswa PT** - CRUD riwayat PT

### 4. **Schema Models**
- Lihat struktur data Mahasiswa
- Lihat struktur data MahasiswaPT
- Field types & validations
- Required vs optional fields

## 📝 Cara Test API via Swagger UI

### Contoh: List Mahasiswa

1. **Expand endpoint** `/mahasiswa` (GET)
2. **Klik** "Try it out"
3. **Isi parameters** (optional):
   - `page`: 1
   - `limit`: 10
   - `search`: Andi
4. **Klik** "Execute"
5. **Lihat response** di section "Responses"

### Contoh: Create Mahasiswa

1. **Expand endpoint** `/mahasiswa` (POST)
2. **Klik** "Try it out"
3. **Edit request body** dengan data yang valid:
   ```json
   {
     "nm_pd": "Test Mahasiswa",
     "jk": "L",
     "nik": "3276080800000008",
     "nisn": "1234567897",
     "tgl_lahir": "2003-01-15",
     "npwp": "",
     "kecamatan": "",
     "kabupaten": "",
     "golongandarah": "",
     "nik_ayah": "",
     "nik_ibu": "",
     "tpt_lahir_ayah": "",
     "tpt_lahir_ibu": "",
     "pekerjaan_ayah": "",
     "pekerjaan_ibu": "",
     "alamat_ayah": "",
     "alamat_ibu": "",
     "rt_ayah": "",
     "rw_ayah": "",
     "kode_pos_ayah": "",
     "rt_ibu": "",
     "rw_ibu": "",
     "kode_pos_ibu": "",
     "size": "",
     "facebook": "",
     "instagram": ""
   }
   ```
4. **Klik** "Execute"
5. **Lihat response** - status code 201 (Created)

### Contoh: Update Mahasiswa

1. **Expand endpoint** `/mahasiswa/{id_pd}` (PUT)
2. **Klik** "Try it out"
3. **Isi parameter** `id_pd`: 1
4. **Edit request body**:
   ```json
   {
     "email": "updated@example.com",
     "telepon_seluler": "081234567890"
   }
   ```
5. **Klik** "Execute"
6. **Lihat response** - status code 200 (OK)

### Contoh: Delete Mahasiswa

1. **Expand endpoint** `/mahasiswa/{id_pd}` (DELETE)
2. **Klik** "Try it out"
3. **Isi parameter** `id_pd`: 5
4. **Klik** "Execute"
5. **Lihat response** - status code 200 dengan message "Mahasiswa terhapus"

## 🎨 UI Elements Explanation

### Bagian-Bagian Swagger UI:

```
┌─────────────────────────────────────────────┐
│  SIMAK API Documentation                    │  ← Header
├─────────────────────────────────────────────┤
│  Health                                     │  ← Tag/Group
│    GET  /health  [Expand]                   │  ← Endpoint
├─────────────────────────────────────────────┤
│  Mahasiswa                                  │
│    GET    /mahasiswa  [Expand]              │
│    POST   /mahasiswa  [Expand]              │
│    GET    /mahasiswa/{id_pd}  [Expand]      │
│    PUT    /mahasiswa/{id_pd}  [Expand]      │
│    DELETE /mahasiswa/{id_pd}  [Expand]      │
├─────────────────────────────────────────────┤
│  Mahasiswa PT                               │
│    GET    /mahasiswa/{id_pd}/pt  [Expand]   │
│    POST   /mahasiswa/{id_pd}/pt  [Expand]   │
│    ...                                      │
├─────────────────────────────────────────────┤
│  Schemas                                    │  ← Data Models
│    Mahasiswa                                │
│    MahasiswaPT                              │
└─────────────────────────────────────────────┘
```

### Color Codes:

- 🟢 **GET** (hijau) - Read data
- 🟡 **POST** (kuning) - Create data
- 🔵 **PUT** (biru) - Update data
- 🔴 **DELETE** (merah) - Delete data

### Response Status Codes:

- **200** - OK (Success)
- **201** - Created (Resource created)
- **400** - Bad Request (Invalid input)
- **404** - Not Found (Resource not found)
- **409** - Conflict (Duplicate entry)
- **500** - Server Error

## 📥 Download OpenAPI Spec

Swagger juga menyediakan OpenAPI spec dalam format JSON:

```
http://localhost:3000/api-docs.json
```

**Kegunaan:**
- Import ke tools lain (Postman, Insomnia, etc)
- Auto-generate client SDK
- API versioning & documentation
- Share dengan team

## 🆚 Swagger UI vs Postman

| Feature | Swagger UI | Postman |
|---------|------------|---------|
| **Installation** | Built-in | Perlu install |
| **Documentation** | Auto-generated | Manual |
| **Sharing** | Via URL | Via JSON file |
| **Testing** | Basic | Advanced |
| **Collections** | ❌ | ✅ |
| **Environment** | ❌ | ✅ |
| **Automation** | ❌ | ✅ |
| **Best for** | Documentation & Quick test | Testing & Automation |

**Rekomendasi:**
- Gunakan **Swagger UI** untuk dokumentasi & quick testing
- Gunakan **Postman** untuk testing kompleks & automation
- Keduanya bisa digunakan bersamaan!

## 🔧 Customization

File konfigurasi Swagger ada di `src/swagger.js`. Anda bisa customize:

### 1. Info & Description
```javascript
info: {
  title: 'SIMAK API',
  version: '1.0.0',
  description: '...'
}
```

### 2. Servers
```javascript
servers: [
  {
    url: 'http://localhost:3000',
    description: 'Development'
  },
  {
    url: 'https://api.simak.ac.id',
    description: 'Production'
  }
]
```

### 3. UI Options (di app.js)
```javascript
swaggerUi.setup(swaggerSpec, {
  customCss: '.swagger-ui .topbar { display: none }',
  customSiteTitle: 'SIMAK API Documentation'
})
```

## 🎓 Tips & Best Practices

### 1. **Always Update Documentation**
Setiap kali menambah/ubah endpoint, update annotations:
```javascript
/**
 * @swagger
 * /endpoint:
 *   get:
 *     summary: ...
 */
```

### 2. **Use Examples**
Berikan contoh yang realistis:
```javascript
example: "andi@example.com"
```

### 3. **Grouping with Tags**
Organisir endpoints dengan tags:
```javascript
tags: [Mahasiswa]
```

### 4. **Schema Reusability**
Gunakan `$ref` untuk schema yang sama:
```javascript
schema:
  $ref: '#/components/schemas/Mahasiswa'
```

### 5. **Error Responses**
Dokumentasikan semua kemungkinan error:
```javascript
responses:
  400:
    $ref: '#/components/responses/BadRequest'
```

## 🐛 Troubleshooting

### Swagger UI tidak muncul
**Solusi:**
1. Pastikan dependencies sudah terinstall
2. Cek console untuk error
3. Restart server

### Endpoint tidak muncul di Swagger
**Solusi:**
1. Pastikan annotations `@swagger` sudah benar
2. Cek path di `apis` config matches route files
3. Restart server setelah update

### Try it out tidak bekerja
**Solusi:**
1. Pastikan server running
2. Cek CORS jika frontend terpisah
3. Lihat browser console untuk error

## 📚 Resources

- [Swagger Official Docs](https://swagger.io/docs/)
- [OpenAPI Specification](https://swagger.io/specification/)
- [Swagger UI Express](https://github.com/scottie1984/swagger-ui-express)
- [Swagger JSDoc](https://github.com/Surnet/swagger-jsdoc)

---

**Happy Testing dengan Swagger UI! 🚀**

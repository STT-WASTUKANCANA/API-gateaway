import { Router } from 'express';
import { pool } from '../db.js';
import { mahasiswaPtSchema } from '../validators.js';
import { parsePagination } from '../utils/pagination.js';

const router = Router();

/**
 * @swagger
 * /mahasiswa/{id_pd}/pt:
 *   get:
 *     summary: List riwayat PT per mahasiswa
 *     description: Mengambil daftar riwayat pendidikan PT untuk mahasiswa tertentu
 *     tags: [Mahasiswa PT]
 *     parameters:
 *       - in: path
 *         name: id_pd
 *         required: true
 *         schema:
 *           type: integer
 *         description: ID mahasiswa
 *       - $ref: '#/components/parameters/PageParam'
 *       - $ref: '#/components/parameters/LimitParam'
 *     responses:
 *       200:
 *         description: Daftar riwayat PT berhasil diambil
 *         content:
 *           application/json:
 *             schema:
 *               allOf:
 *                 - $ref: '#/components/schemas/PaginatedResponse'
 *                 - type: object
 *                   properties:
 *                     data:
 *                       type: array
 *                       items:
 *                         $ref: '#/components/schemas/MahasiswaPT'
 *       400:
 *         $ref: '#/components/responses/BadRequest'
 *       500:
 *         $ref: '#/components/responses/ServerError'
 */
router.get('/mahasiswa/:id_pd/pt', async (req, res, next) => {
  try {
    const id_pd = parseInt(req.params.id_pd, 10);
    if (isNaN(id_pd)) return res.status(400).json({ message: 'id_pd harus berupa angka' });

    const { limit, offset, page } = parsePagination(req.query);
    const [rows] = await pool.query(
      `SELECT * FROM mahasiswa_pt WHERE id_pd = :id_pd ORDER BY tgl_masuk_sp DESC LIMIT :limit OFFSET :offset`,
      { id_pd, limit, offset }
    );
    const [[{ total }]] = await pool.query(
      `SELECT COUNT(*) AS total FROM mahasiswa_pt WHERE id_pd = :id_pd`,
      { id_pd }
    );

    res.json({ data: rows, page, limit, total });
  } catch (err) {
    next(err);
  }
});

/**
 * @swagger
 * /mahasiswa_pt/{id_reg_pd}:
 *   get:
 *     summary: Detail riwayat PT by ID
 *     description: Mengambil detail riwayat pendidikan PT berdasarkan ID registrasi
 *     tags: [Mahasiswa PT]
 *     parameters:
 *       - in: path
 *         name: id_reg_pd
 *         required: true
 *         schema:
 *           type: integer
 *         description: ID registrasi pendidikan
 *     responses:
 *       200:
 *         description: Detail riwayat PT berhasil diambil
 *         content:
 *           application/json:
 *             schema:
 *               $ref: '#/components/schemas/MahasiswaPT'
 *       400:
 *         $ref: '#/components/responses/BadRequest'
 *       404:
 *         $ref: '#/components/responses/NotFound'
 *       500:
 *         $ref: '#/components/responses/ServerError'
 */
router.get('/mahasiswa_pt/:id_reg_pd', async (req, res, next) => {
  try {
    const id_reg_pd = parseInt(req.params.id_reg_pd, 10);
    if (isNaN(id_reg_pd)) return res.status(400).json({ message: 'id_reg_pd harus berupa angka' });

    const [[row]] = await pool.query(
      `SELECT * FROM mahasiswa_pt WHERE id_reg_pd = :id_reg_pd`,
      { id_reg_pd }
    );
    if (!row) return res.status(404).json({ message: 'Riwayat PT tidak ditemukan' });
    res.json(row);
  } catch (err) {
    next(err);
  }
});

/**
 * @swagger
 * /mahasiswa/{id_pd}/pt:
 *   post:
 *     summary: Tambah riwayat PT
 *     description: Membuat riwayat pendidikan PT baru untuk mahasiswa
 *     tags: [Mahasiswa PT]
 *     parameters:
 *       - in: path
 *         name: id_pd
 *         required: true
 *         schema:
 *           type: integer
 *         description: ID mahasiswa
 *     requestBody:
 *       required: true
 *       content:
 *         application/json:
 *           schema:
 *             type: object
 *             required:
 *               - nipd
 *               - id_feeder
 *             properties:
 *               nipd:
 *                 type: string
 *                 example: "2024123456"
 *               id_feeder:
 *                 type: string
 *                 example: "FEED-NEW-001"
 *               id_sms:
 *                 type: integer
 *                 example: 11
 *               id_sp:
 *                 type: integer
 *                 example: 1
 *               tgl_masuk_sp:
 *                 type: string
 *                 format: date
 *                 example: "2024-09-01"
 *               id_jns_daftar:
 *                 type: integer
 *                 example: 1
 *               status:
 *                 type: integer
 *                 example: 0
 *               email_studen:
 *                 type: string
 *                 example: "student@university.ac.id"
 *               id_beasiswa:
 *                 type: integer
 *                 example: 0
 *               kode_pendaftaran:
 *                 type: string
 *                 example: "PD999"
 *     responses:
 *       201:
 *         description: Riwayat PT berhasil dibuat
 *         content:
 *           application/json:
 *             schema:
 *               $ref: '#/components/schemas/MahasiswaPT'
 *       400:
 *         $ref: '#/components/responses/BadRequest'
 *       409:
 *         $ref: '#/components/responses/Conflict'
 *       500:
 *         $ref: '#/components/responses/ServerError'
 */
router.post('/mahasiswa/:id_pd/pt', async (req, res, next) => {
  try {
    const id_pd = parseInt(req.params.id_pd, 10);
    if (isNaN(id_pd)) return res.status(400).json({ message: 'id_pd harus berupa angka' });

    const { error, value } = mahasiswaPtSchema.validate(req.body, { abortEarly:false });
    if (error) return res.status(400).json({ message: 'Validasi gagal', details: error.details });

    const [result] = await pool.query(
      `INSERT INTO mahasiswa_pt
       (id_pd, nipd, id_sms, id_sp, tgl_masuk_sp, id_jns_daftar, status, id_feeder, email_studen, id_beasiswa, kode_pendaftaran)
       VALUES (:id_pd, :nipd, :id_sms, :id_sp, :tgl_masuk_sp, :id_jns_daftar, :status, :id_feeder, :email_studen, :id_beasiswa, :kode_pendaftaran)`,
      { id_pd, ...value }
    );

    const id_reg_pd = result.insertId;
    const [[created]] = await pool.query(
      `SELECT * FROM mahasiswa_pt WHERE id_reg_pd = :id_reg_pd`,
      { id_reg_pd }
    );
    res.status(201).json(created);
  } catch (err) {
    // kemungkinan error: duplicate nipd (UNIQUE)
    if (err && err.code === 'ER_DUP_ENTRY') {
      err.status = 409;
      err.message = 'nipd sudah digunakan';
    }
    next(err);
  }
});

/**
 * @swagger
 * /mahasiswa_pt/{id_reg_pd}:
 *   put:
 *     summary: Update riwayat PT
 *     description: Update data riwayat pendidikan PT (partial update)
 *     tags: [Mahasiswa PT]
 *     parameters:
 *       - in: path
 *         name: id_reg_pd
 *         required: true
 *         schema:
 *           type: integer
 *         description: ID registrasi pendidikan
 *     requestBody:
 *       required: true
 *       content:
 *         application/json:
 *           schema:
 *             type: object
 *             properties:
 *               status:
 *                 type: integer
 *                 example: 1
 *               email_studen:
 *                 type: string
 *                 example: "newemail@university.ac.id"
 *               ipk:
 *                 type: number
 *                 example: 3.75
 *     responses:
 *       200:
 *         description: Riwayat PT berhasil diupdate
 *         content:
 *           application/json:
 *             schema:
 *               $ref: '#/components/schemas/MahasiswaPT'
 *       400:
 *         $ref: '#/components/responses/BadRequest'
 *       404:
 *         $ref: '#/components/responses/NotFound'
 *       409:
 *         $ref: '#/components/responses/Conflict'
 *       500:
 *         $ref: '#/components/responses/ServerError'
 */
router.put('/mahasiswa_pt/:id_reg_pd', async (req, res, next) => {
  try {
    const id_reg_pd = parseInt(req.params.id_reg_pd, 10);
    if (isNaN(id_reg_pd)) return res.status(400).json({ message: 'id_reg_pd harus berupa angka' });

    // validasi parsial
    const { error, value } = mahasiswaPtSchema.fork(Object.keys(mahasiswaPtSchema.describe().keys), (schema) => schema.optional()).validate(req.body, { abortEarly:false });
    if (error) return res.status(400).json({ message: 'Validasi gagal', details: error.details });

    const setClauses = [];
    const params = { id_reg_pd };
    
    Object.keys(value).forEach(key => {
      if (value[key] !== undefined) {
        setClauses.push(`${key} = :${key}`);
        params[key] = value[key];
      }
    });

    if (setClauses.length === 0) {
      return res.status(400).json({ message: 'Tidak ada data untuk diupdate' });
    }

    const [result] = await pool.query(
      `UPDATE mahasiswa_pt SET ${setClauses.join(', ')} WHERE id_reg_pd = :id_reg_pd`,
      params
    );
    if (result.affectedRows === 0) return res.status(404).json({ message: 'Riwayat PT tidak ditemukan' });

    const [[updated]] = await pool.query(
      `SELECT * FROM mahasiswa_pt WHERE id_reg_pd = :id_reg_pd`,
      { id_reg_pd }
    );
    res.json(updated);
  } catch (err) {
    if (err && err.code === 'ER_DUP_ENTRY') {
      err.status = 409;
      err.message = 'nipd sudah digunakan';
    }
    next(err);
  }
});

/**
 * @swagger
 * /mahasiswa_pt/{id_reg_pd}:
 *   delete:
 *     summary: Hapus riwayat PT
 *     description: Hapus data riwayat pendidikan PT
 *     tags: [Mahasiswa PT]
 *     parameters:
 *       - in: path
 *         name: id_reg_pd
 *         required: true
 *         schema:
 *           type: integer
 *         description: ID registrasi pendidikan
 *     responses:
 *       200:
 *         description: Riwayat PT berhasil dihapus
 *         content:
 *           application/json:
 *             schema:
 *               type: object
 *               properties:
 *                 message:
 *                   type: string
 *                   example: "Riwayat PT terhapus"
 *       400:
 *         $ref: '#/components/responses/BadRequest'
 *       404:
 *         $ref: '#/components/responses/NotFound'
 *       500:
 *         $ref: '#/components/responses/ServerError'
 */
router.delete('/mahasiswa_pt/:id_reg_pd', async (req, res, next) => {
  try {
    const id_reg_pd = parseInt(req.params.id_reg_pd, 10);
    if (isNaN(id_reg_pd)) return res.status(400).json({ message: 'id_reg_pd harus berupa angka' });

    const [result] = await pool.query(
      `DELETE FROM mahasiswa_pt WHERE id_reg_pd = :id_reg_pd`,
      { id_reg_pd }
    );
    if (result.affectedRows === 0) return res.status(404).json({ message: 'Riwayat PT tidak ditemukan' });

    res.json({ message: 'Riwayat PT terhapus' });
  } catch (err) {
    next(err);
  }
});

export default router;

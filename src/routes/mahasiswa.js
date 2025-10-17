import { Router } from 'express';
import { pool } from '../db.js';
import { mahasiswaSchema } from '../validators.js';
import { parsePagination } from '../utils/pagination.js';

const router = Router();

/**
 * @swagger
 * /mahasiswa:
 *   get:
 *     summary: List semua mahasiswa
 *     description: Mengambil daftar mahasiswa dengan support pagination dan pencarian
 *     tags: [Mahasiswa]
 *     parameters:
 *       - $ref: '#/components/parameters/PageParam'
 *       - $ref: '#/components/parameters/LimitParam'
 *       - $ref: '#/components/parameters/SearchParam'
 *     responses:
 *       200:
 *         description: Daftar mahasiswa berhasil diambil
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
 *                         $ref: '#/components/schemas/Mahasiswa'
 *             example:
 *               data:
 *                 - id_pd: 1
 *                   nm_pd: "Andi Saputra"
 *                   jk: "L"
 *                   tgl_lahir: "2000-05-12"
 *                   nipd: "2018123456"
 *                   status: 0
 *               page: 1
 *               limit: 10
 *               total: 5
 *       500:
 *         $ref: '#/components/responses/ServerError'
 */
router.get('/', async (req, res, next) => {
  try {
    const { search } = req.query;
    const { limit, offset, page } = parsePagination(req.query);

    const where = [];
    const params = {};
    if (search) {
      where.push('(m.nm_pd LIKE :kw OR m.nik LIKE :kw)');
      params.kw = `%${search}%`;
    }

    const whereSql = where.length ? `WHERE ${where.join(' AND ')}` : '';

    const [rows] = await pool.query(
      `SELECT m.id_pd, m.nm_pd, m.jk, m.tgl_lahir, mp.nipd, mp.id_sms, mp.status
       FROM mahasiswa m
       LEFT JOIN mahasiswa_pt mp ON mp.id_pd = m.id_pd
       ${whereSql}
       ORDER BY m.nm_pd ASC
       LIMIT :limit OFFSET :offset`,
      { ...params, limit, offset }
    );

    const [[{ total }]] = await pool.query(
      `SELECT COUNT(*) AS total FROM mahasiswa m ${whereSql}`,
      params
    );

    res.json({ data: rows, page, limit, total });
  } catch (err) {
    next(err);
  }
});

/**
 * @swagger
 * /mahasiswa/{id_pd}:
 *   get:
 *     summary: Detail mahasiswa by ID
 *     description: Mengambil detail mahasiswa beserta riwayat pendidikan PT
 *     tags: [Mahasiswa]
 *     parameters:
 *       - in: path
 *         name: id_pd
 *         required: true
 *         schema:
 *           type: integer
 *         description: ID mahasiswa
 *     responses:
 *       200:
 *         description: Detail mahasiswa berhasil diambil
 *         content:
 *           application/json:
 *             schema:
 *               allOf:
 *                 - $ref: '#/components/schemas/Mahasiswa'
 *                 - type: object
 *                   properties:
 *                     riwayat_pt:
 *                       type: array
 *                       items:
 *                         $ref: '#/components/schemas/MahasiswaPT'
 *       400:
 *         $ref: '#/components/responses/BadRequest'
 *       404:
 *         $ref: '#/components/responses/NotFound'
 *       500:
 *         $ref: '#/components/responses/ServerError'
 */
router.get('/:id_pd', async (req, res, next) => {
  try {
    const id_pd = parseInt(req.params.id_pd, 10);
    if (isNaN(id_pd)) return res.status(400).json({ message: 'id_pd harus berupa angka' });

    const [[mhs]] = await pool.query(
      `SELECT * FROM mahasiswa WHERE id_pd = :id_pd`,
      { id_pd }
    );
    if (!mhs) return res.status(404).json({ message: 'Mahasiswa tidak ditemukan' });

    const [riwayat] = await pool.query(
      `SELECT * FROM mahasiswa_pt WHERE id_pd = :id_pd ORDER BY tgl_masuk_sp DESC`,
      { id_pd }
    );

    res.json({ ...mhs, riwayat_pt: riwayat });
  } catch (err) {
    next(err);
  }
});

/**
 * @swagger
 * /mahasiswa:
 *   post:
 *     summary: Tambah mahasiswa baru
 *     description: Membuat data mahasiswa baru
 *     tags: [Mahasiswa]
 *     requestBody:
 *       required: true
 *       content:
 *         application/json:
 *           schema:
 *             type: object
 *             required:
 *               - nm_pd
 *               - nik
 *               - nisn
 *               - tgl_lahir
 *             properties:
 *               nm_pd:
 *                 type: string
 *                 example: "Budi Santoso"
 *               jk:
 *                 type: string
 *                 enum: [L, P]
 *                 example: "L"
 *               nik:
 *                 type: string
 *                 example: "3276070700000007"
 *               nisn:
 *                 type: string
 *                 example: "1234567896"
 *               tmpt_lahir:
 *                 type: string
 *                 example: "Jakarta"
 *               tgl_lahir:
 *                 type: string
 *                 format: date
 *                 example: "2002-07-20"
 *               id_agama:
 *                 type: integer
 *                 example: 1
 *               email:
 *                 type: string
 *                 example: "budi@example.com"
 *               npwp:
 *                 type: string
 *                 example: "00.000.000.0-000.000"
 *               kecamatan:
 *                 type: string
 *                 example: "Test Kec"
 *               kabupaten:
 *                 type: string
 *                 example: "Test Kab"
 *               golongandarah:
 *                 type: string
 *                 example: "O"
 *               nik_ayah:
 *                 type: string
 *                 example: ""
 *               nik_ibu:
 *                 type: string
 *                 example: ""
 *               facebook:
 *                 type: string
 *                 example: ""
 *               instagram:
 *                 type: string
 *                 example: ""
 *     responses:
 *       201:
 *         description: Mahasiswa berhasil dibuat
 *         content:
 *           application/json:
 *             schema:
 *               $ref: '#/components/schemas/Mahasiswa'
 *       400:
 *         $ref: '#/components/responses/BadRequest'
 *       500:
 *         $ref: '#/components/responses/ServerError'
 */
router.post('/', async (req, res, next) => {
  try {
    const { error, value } = mahasiswaSchema.validate(req.body, { abortEarly:false });
    if (error) return res.status(400).json({ message: 'Validasi gagal', details: error.details });

    const [result] = await pool.query(
      `INSERT INTO mahasiswa
       (nm_pd, jk, nik, nisn, tmpt_lahir, tgl_lahir, id_agama, email, a_terima_kps, no_kps, kewarganegaraan,
        npwp, kecamatan, kabupaten, golongandarah, nik_ayah, nik_ibu, tpt_lahir_ayah, tpt_lahir_ibu,
        pekerjaan_ayah, pekerjaan_ibu, alamat_ayah, alamat_ibu, rt_ayah, rw_ayah, kode_pos_ayah,
        rt_ibu, rw_ibu, kode_pos_ibu, size, facebook, instagram)
       VALUES (:nm_pd, :jk, :nik, :nisn, :tmpt_lahir, :tgl_lahir, :id_agama, :email, :a_terima_kps, :no_kps, :kewarganegaraan,
        :npwp, :kecamatan, :kabupaten, :golongandarah, :nik_ayah, :nik_ibu, :tpt_lahir_ayah, :tpt_lahir_ibu,
        :pekerjaan_ayah, :pekerjaan_ibu, :alamat_ayah, :alamat_ibu, :rt_ayah, :rw_ayah, :kode_pos_ayah,
        :rt_ibu, :rw_ibu, :kode_pos_ibu, :size, :facebook, :instagram)`,
      { ...value }
    );

    const id_pd = result.insertId;
    const [[created]] = await pool.query(`SELECT * FROM mahasiswa WHERE id_pd = :id_pd`, { id_pd });
    res.status(201).json(created);
  } catch (err) {
    next(err);
  }
});

/**
 * @swagger
 * /mahasiswa/{id_pd}:
 *   put:
 *     summary: Update data mahasiswa
 *     description: Update data mahasiswa yang sudah ada (partial update)
 *     tags: [Mahasiswa]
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
 *             properties:
 *               nm_pd:
 *                 type: string
 *               email:
 *                 type: string
 *               telepon_seluler:
 *                 type: string
 *           example:
 *             email: "updated@example.com"
 *             telepon_seluler: "081234567890"
 *     responses:
 *       200:
 *         description: Mahasiswa berhasil diupdate
 *         content:
 *           application/json:
 *             schema:
 *               $ref: '#/components/schemas/Mahasiswa'
 *       400:
 *         $ref: '#/components/responses/BadRequest'
 *       404:
 *         $ref: '#/components/responses/NotFound'
 *       500:
 *         $ref: '#/components/responses/ServerError'
 */
router.put('/:id_pd', async (req, res, next) => {
  try {
    const id_pd = parseInt(req.params.id_pd, 10);
    if (isNaN(id_pd)) return res.status(400).json({ message: 'id_pd harus berupa angka' });

    const { error, value } = mahasiswaSchema.fork(Object.keys(mahasiswaSchema.describe().keys), (schema) => schema.optional()).validate(req.body, { abortEarly:false });
    if (error) return res.status(400).json({ message: 'Validasi gagal', details: error.details });

    const setClauses = [];
    const params = { id_pd };
    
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
      `UPDATE mahasiswa SET ${setClauses.join(', ')} WHERE id_pd = :id_pd`,
      params
    );

    if (result.affectedRows === 0) return res.status(404).json({ message: 'Mahasiswa tidak ditemukan' });

    const [[updated]] = await pool.query(`SELECT * FROM mahasiswa WHERE id_pd = :id_pd`, { id_pd });
    res.json(updated);
  } catch (err) {
    next(err);
  }
});

/**
 * @swagger
 * /mahasiswa/{id_pd}:
 *   delete:
 *     summary: Hapus mahasiswa
 *     description: Hapus data mahasiswa (akan cascade delete ke riwayat PT)
 *     tags: [Mahasiswa]
 *     parameters:
 *       - in: path
 *         name: id_pd
 *         required: true
 *         schema:
 *           type: integer
 *         description: ID mahasiswa
 *     responses:
 *       200:
 *         description: Mahasiswa berhasil dihapus
 *         content:
 *           application/json:
 *             schema:
 *               type: object
 *               properties:
 *                 message:
 *                   type: string
 *                   example: "Mahasiswa terhapus"
 *       400:
 *         $ref: '#/components/responses/BadRequest'
 *       404:
 *         $ref: '#/components/responses/NotFound'
 *       500:
 *         $ref: '#/components/responses/ServerError'
 */
router.delete('/:id_pd', async (req, res, next) => {
  try {
    const id_pd = parseInt(req.params.id_pd, 10);
    if (isNaN(id_pd)) return res.status(400).json({ message: 'id_pd harus berupa angka' });

    const [result] = await pool.query(`DELETE FROM mahasiswa WHERE id_pd = :id_pd`, { id_pd });
    if (result.affectedRows === 0) return res.status(404).json({ message: 'Mahasiswa tidak ditemukan' });

    res.json({ message: 'Mahasiswa terhapus' });
  } catch (err) {
    next(err);
  }
});

export default router;

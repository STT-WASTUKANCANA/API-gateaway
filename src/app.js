import express from 'express';
import dotenv from 'dotenv';
import swaggerUi from 'swagger-ui-express';
import { swaggerSpec } from './swagger.js';
import mahasiswaRoutes from './routes/mahasiswa.js';
import mptRoutes from './routes/mahasiswa_pt.js';
import { notFound, errorHandler } from './middleware/error.js';

dotenv.config();
const app = express();

app.use(express.json());

// Swagger Documentation
app.use('/api-docs', swaggerUi.serve, swaggerUi.setup(swaggerSpec, {
  customCss: '.swagger-ui .topbar { display: none }',
  customSiteTitle: 'SIMAK API Documentation',
  customfavIcon: '/favicon.ico'
}));

// Swagger JSON endpoint
app.get('/api-docs.json', (req, res) => {
  res.setHeader('Content-Type', 'application/json');
  res.send(swaggerSpec);
});

/**
 * @swagger
 * /health:
 *   get:
 *     summary: Health check
 *     description: Endpoint untuk mengecek status API
 *     tags: [Health]
 *     responses:
 *       200:
 *         description: API berjalan normal
 *         content:
 *           application/json:
 *             schema:
 *               type: object
 *               properties:
 *                 ok:
 *                   type: boolean
 *                   example: true
 */
app.get('/health', (req, res) => res.json({ ok: true }));

// routes
app.use('/mahasiswa', mahasiswaRoutes);
app.use('/', mptRoutes); // endpoints /mahasiswa/:id_pd/pt dan /mahasiswa_pt/:id_reg_pd

// 404 & error
app.use(notFound);
app.use(errorHandler);

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`SIMAK API running on http://localhost:${PORT}`);
  console.log(`Swagger UI available at http://localhost:${PORT}/api-docs`);
});

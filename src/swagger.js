import swaggerJsdoc from 'swagger-jsdoc';

const options = {
  definition: {
    openapi: '3.0.0',
    info: {
      title: 'SIMAK API - Sistem Informasi Akademik Mahasiswa',
      version: '1.0.0',
      description: `
        API Gateway untuk sistem informasi akademik mahasiswa.
        
        ## Fitur
        - CRUD Mahasiswa
        - CRUD Riwayat Mahasiswa PT (Perguruan Tinggi)
        - Pagination & Search
        - Input validation
        - Foreign key cascade delete
        
        ## Base URL
        \`http://localhost:3000\`
        
        ## Authentication
        Saat ini API belum menggunakan authentication.
      `,
      contact: {
        name: 'API Support',
        email: 'saiavivymaza@gmail.com'
      },
      license: {
        name: 'ISC',
      }
    },
    servers: [
      {
        url: 'http://localhost:3000',
        description: 'Development server'
      },
      {
        url: 'http://localhost:3001',
        description: 'Alternative port'
      }
    ],
    tags: [
      {
        name: 'Health',
        description: 'Health check endpoint'
      },
      {
        name: 'Mahasiswa',
        description: 'Operasi CRUD untuk data mahasiswa'
      },
      {
        name: 'Mahasiswa PT',
        description: 'Operasi CRUD untuk riwayat pendidikan mahasiswa di perguruan tinggi'
      }
    ],
    components: {
      schemas: {
        Mahasiswa: {
          type: 'object',
          required: ['nm_pd', 'nik', 'nisn', 'tgl_lahir'],
          properties: {
            id_pd: {
              type: 'integer',
              description: 'ID mahasiswa (auto-generated)',
              example: 1
            },
            nm_pd: {
              type: 'string',
              maxLength: 50,
              description: 'Nama lengkap mahasiswa',
              example: 'Andi Saputra'
            },
            jk: {
              type: 'string',
              enum: ['L', 'P'],
              description: 'Jenis kelamin (L=Laki-laki, P=Perempuan)',
              example: 'L'
            },
            nik: {
              type: 'string',
              minLength: 16,
              maxLength: 16,
              description: 'NIK (Nomor Induk Kependudukan)',
              example: '3276010100000001'
            },
            nisn: {
              type: 'string',
              minLength: 10,
              maxLength: 10,
              description: 'NISN (Nomor Induk Siswa Nasional)',
              example: '1234567890'
            },
            tmpt_lahir: {
              type: 'string',
              maxLength: 20,
              description: 'Tempat lahir',
              example: 'Bandung'
            },
            tgl_lahir: {
              type: 'string',
              format: 'date',
              description: 'Tanggal lahir (YYYY-MM-DD)',
              example: '2000-05-12'
            },
            id_agama: {
              type: 'integer',
              description: 'ID agama',
              example: 1
            },
            email: {
              type: 'string',
              format: 'email',
              maxLength: 50,
              description: 'Email mahasiswa',
              example: 'andi@example.com'
            },
            telepon_seluler: {
              type: 'string',
              maxLength: 20,
              description: 'Nomor HP',
              example: '081234567890'
            },
            npwp: {
              type: 'string',
              maxLength: 25,
              description: 'Nomor NPWP',
              example: '12.345.678.9-012.345'
            },
            kecamatan: {
              type: 'string',
              maxLength: 50,
              example: 'Coblong'
            },
            kabupaten: {
              type: 'string',
              maxLength: 50,
              example: 'Kota Bandung'
            },
            golongandarah: {
              type: 'string',
              maxLength: 2,
              enum: ['A', 'B', 'AB', 'O'],
              example: 'O'
            }
          }
        },
        MahasiswaPT: {
          type: 'object',
          required: ['nipd', 'id_feeder'],
          properties: {
            id_reg_pd: {
              type: 'integer',
              description: 'ID registrasi pendidikan (auto-generated)',
              example: 101
            },
            id_pd: {
              type: 'integer',
              description: 'ID mahasiswa (foreign key)',
              example: 1
            },
            nipd: {
              type: 'string',
              maxLength: 18,
              description: 'NIPD (Nomor Induk Pendidikan)',
              example: '2018123456'
            },
            id_feeder: {
              type: 'string',
              maxLength: 255,
              description: 'ID dari sistem feeder',
              example: 'FEED-001'
            },
            id_sms: {
              type: 'integer',
              description: 'ID semester',
              example: 11
            },
            id_sp: {
              type: 'integer',
              description: 'ID satuan pendidikan',
              example: 1
            },
            tgl_masuk_sp: {
              type: 'string',
              format: 'date',
              description: 'Tanggal masuk satuan pendidikan',
              example: '2018-09-01'
            },
            id_jns_daftar: {
              type: 'integer',
              description: 'ID jenis pendaftaran',
              example: 1
            },
            id_jns_keluar: {
              type: 'string',
              maxLength: 1,
              description: 'ID jenis keluar',
              example: '4'
            },
            status: {
              type: 'integer',
              enum: [0, 1, 2, 3, 4],
              description: '0=Belum aktif, 1=Aktif, 2=Mengundurkan Diri, 3=DO, 4=Lulus',
              example: 0
            },
            email_studen: {
              type: 'string',
              format: 'email',
              maxLength: 50,
              description: 'Email student/kampus',
              example: 'andi@student.ac.id'
            },
            ipk: {
              type: 'number',
              format: 'double',
              description: 'IPK mahasiswa',
              example: 3.45
            },
            kode_pendaftaran: {
              type: 'string',
              maxLength: 8,
              description: 'Kode pendaftaran',
              example: 'PD001'
            }
          }
        },
        Error: {
          type: 'object',
          properties: {
            message: {
              type: 'string',
              description: 'Pesan error',
              example: 'Mahasiswa tidak ditemukan'
            },
            details: {
              type: 'array',
              description: 'Detail error validasi',
              items: {
                type: 'object',
                properties: {
                  message: {
                    type: 'string'
                  },
                  path: {
                    type: 'array',
                    items: {
                      type: 'string'
                    }
                  }
                }
              }
            }
          }
        },
        PaginatedResponse: {
          type: 'object',
          properties: {
            data: {
              type: 'array',
              items: {
                type: 'object'
              }
            },
            page: {
              type: 'integer',
              description: 'Halaman saat ini',
              example: 1
            },
            limit: {
              type: 'integer',
              description: 'Jumlah data per halaman',
              example: 10
            },
            total: {
              type: 'integer',
              description: 'Total data',
              example: 5
            }
          }
        }
      },
      parameters: {
        PageParam: {
          in: 'query',
          name: 'page',
          schema: {
            type: 'integer',
            minimum: 1,
            default: 1
          },
          description: 'Nomor halaman'
        },
        LimitParam: {
          in: 'query',
          name: 'limit',
          schema: {
            type: 'integer',
            minimum: 1,
            maximum: 100,
            default: 10
          },
          description: 'Jumlah data per halaman (max: 100)'
        },
        SearchParam: {
          in: 'query',
          name: 'search',
          schema: {
            type: 'string'
          },
          description: 'Kata kunci pencarian (nama atau NIK)'
        }
      },
      responses: {
        BadRequest: {
          description: 'Bad Request - Input tidak valid',
          content: {
            'application/json': {
              schema: {
                $ref: '#/components/schemas/Error'
              }
            }
          }
        },
        NotFound: {
          description: 'Not Found - Data tidak ditemukan',
          content: {
            'application/json': {
              schema: {
                $ref: '#/components/schemas/Error'
              }
            }
          }
        },
        Conflict: {
          description: 'Conflict - Data sudah ada (duplicate)',
          content: {
            'application/json': {
              schema: {
                $ref: '#/components/schemas/Error'
              }
            }
          }
        },
        ServerError: {
          description: 'Internal Server Error',
          content: {
            'application/json': {
              schema: {
                $ref: '#/components/schemas/Error'
              }
            }
          }
        }
      }
    }
  },
  apis: ['./src/routes/*.js', './src/app.js']
};

export const swaggerSpec = swaggerJsdoc(options);

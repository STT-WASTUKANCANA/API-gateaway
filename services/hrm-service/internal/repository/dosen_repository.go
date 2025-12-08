package repository

import (
	"database/sql"
	"fmt"
)

type Dosen struct {
	IDDosen        int32
	NIDN           string
	NIP            string
	NIK            string
	NamaDosen      string
	GelarDepan     string
	GelarBelakang  string
	JenisKelamin   string
	TempatLahir    string
	TanggalLahir   string
	IDAgama        int32
	EmailInstitusi string
	TeleponSeluler string
	IsActive       int32
	CreatedAt      string
	UpdatedAt      string
}

type DosenRepository interface {
	Create(dosen *Dosen) (*Dosen, error)
	GetByID(id int32) (*Dosen, error)
	List(page, pageSize int32, search string) ([]*Dosen, int32, error)
	Update(dosen *Dosen) (*Dosen, error)
	Delete(id int32) error
}

type dosenRepository struct {
	db *sql.DB
}

func NewDosenRepository(db *sql.DB) DosenRepository {
	return &dosenRepository{db: db}
}

func (r *dosenRepository) Create(dosen *Dosen) (*Dosen, error) {
	query := `
		INSERT INTO dosen (
			nidn, nama_dosen, gelar_depan, gelar_belakang,
			jenis_kelamin, tempat_lahir, tanggal_lahir,
			id_agama, nik, email_institusi, telepon_seluler, is_active
		) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 1)
	`

	result, err := r.db.Exec(query,
		dosen.NIDN,
		dosen.NamaDosen,
		dosen.GelarDepan,
		dosen.GelarBelakang,
		dosen.JenisKelamin,
		dosen.TempatLahir,
		dosen.TanggalLahir,
		dosen.IDAgama,
		dosen.NIK,
		dosen.EmailInstitusi,
		dosen.TeleponSeluler,
	)
	if err != nil {
		return nil, fmt.Errorf("failed to create dosen: %w", err)
	}

	id, err := result.LastInsertId()
	if err != nil {
		return nil, fmt.Errorf("failed to get last insert id: %w", err)
	}

	return r.GetByID(int32(id))
}

func (r *dosenRepository) GetByID(id int32) (*Dosen, error) {
	query := `
		SELECT 
			id_dosen, COALESCE(nidn, ''), COALESCE(nip, ''), COALESCE(nik, ''),
			nama_dosen, COALESCE(gelar_depan, ''), COALESCE(gelar_belakang, ''),
			jenis_kelamin, COALESCE(tempat_lahir, ''), COALESCE(tanggal_lahir, ''),
			id_agama, COALESCE(email_institusi, ''), COALESCE(telepon_seluler, ''),
			is_active, COALESCE(created_at, ''), COALESCE(updated_at, '')
		FROM dosen
		WHERE id_dosen = ? AND is_active = 1
	`

	dosen := &Dosen{}
	err := r.db.QueryRow(query, id).Scan(
		&dosen.IDDosen,
		&dosen.NIDN,
		&dosen.NIP,
		&dosen.NIK,
		&dosen.NamaDosen,
		&dosen.GelarDepan,
		&dosen.GelarBelakang,
		&dosen.JenisKelamin,
		&dosen.TempatLahir,
		&dosen.TanggalLahir,
		&dosen.IDAgama,
		&dosen.EmailInstitusi,
		&dosen.TeleponSeluler,
		&dosen.IsActive,
		&dosen.CreatedAt,
		&dosen.UpdatedAt,
	)
	if err == sql.ErrNoRows {
		return nil, fmt.Errorf("dosen not found")
	}
	if err != nil {
		return nil, fmt.Errorf("failed to get dosen: %w", err)
	}

	return dosen, nil
}

func (r *dosenRepository) List(page, pageSize int32, search string) ([]*Dosen, int32, error) {
	offset := (page - 1) * pageSize

	// Count total
	countQuery := `
		SELECT COUNT(*) FROM dosen 
		WHERE is_active = 1
		AND (? = '' OR nama_dosen LIKE ? OR nidn LIKE ? OR email_institusi LIKE ?)
	`
	searchPattern := "%" + search + "%"

	var total int32
	err := r.db.QueryRow(countQuery, search, searchPattern, searchPattern, searchPattern).Scan(&total)
	if err != nil {
		return nil, 0, fmt.Errorf("failed to count dosen: %w", err)
	}

	// Get data
	query := `
		SELECT 
			id_dosen, COALESCE(nidn, ''), COALESCE(nip, ''), COALESCE(nik, ''),
			nama_dosen, COALESCE(gelar_depan, ''), COALESCE(gelar_belakang, ''),
			jenis_kelamin, COALESCE(tempat_lahir, ''), COALESCE(tanggal_lahir, ''),
			id_agama, COALESCE(email_institusi, ''), COALESCE(telepon_seluler, ''),
			is_active, COALESCE(created_at, ''), COALESCE(updated_at, '')
		FROM dosen
		WHERE is_active = 1
		AND (? = '' OR nama_dosen LIKE ? OR nidn LIKE ? OR email_institusi LIKE ?)
		ORDER BY created_at DESC
		LIMIT ? OFFSET ?
	`

	rows, err := r.db.Query(query, search, searchPattern, searchPattern, searchPattern, pageSize, offset)
	if err != nil {
		return nil, 0, fmt.Errorf("failed to list dosen: %w", err)
	}
	defer rows.Close()

	dosenList := make([]*Dosen, 0)
	for rows.Next() {
		dosen := &Dosen{}
		err := rows.Scan(
			&dosen.IDDosen,
			&dosen.NIDN,
			&dosen.NIP,
			&dosen.NIK,
			&dosen.NamaDosen,
			&dosen.GelarDepan,
			&dosen.GelarBelakang,
			&dosen.JenisKelamin,
			&dosen.TempatLahir,
			&dosen.TanggalLahir,
			&dosen.IDAgama,
			&dosen.EmailInstitusi,
			&dosen.TeleponSeluler,
			&dosen.IsActive,
			&dosen.CreatedAt,
			&dosen.UpdatedAt,
		)
		if err != nil {
			return nil, 0, fmt.Errorf("failed to scan dosen: %w", err)
		}
		dosenList = append(dosenList, dosen)
	}

	return dosenList, total, nil
}

func (r *dosenRepository) Update(dosen *Dosen) (*Dosen, error) {
	query := `
		UPDATE dosen SET
			nama_dosen = ?,
			gelar_depan = ?,
			gelar_belakang = ?,
			jenis_kelamin = ?,
			tempat_lahir = ?,
			tanggal_lahir = ?,
			id_agama = ?,
			email_institusi = ?,
			telepon_seluler = ?
		WHERE id_dosen = ? AND is_active = 1
	`

	result, err := r.db.Exec(query,
		dosen.NamaDosen,
		dosen.GelarDepan,
		dosen.GelarBelakang,
		dosen.JenisKelamin,
		dosen.TempatLahir,
		dosen.TanggalLahir,
		dosen.IDAgama,
		dosen.EmailInstitusi,
		dosen.TeleponSeluler,
		dosen.IDDosen,
	)
	if err != nil {
		return nil, fmt.Errorf("failed to update dosen: %w", err)
	}

	rows, err := result.RowsAffected()
	if err != nil {
		return nil, fmt.Errorf("failed to get affected rows: %w", err)
	}
	if rows == 0 {
		return nil, fmt.Errorf("dosen not found")
	}

	return r.GetByID(dosen.IDDosen)
}

func (r *dosenRepository) Delete(id int32) error {
	query := `UPDATE dosen SET is_active = 0 WHERE id_dosen = ?`
	result, err := r.db.Exec(query, id)
	if err != nil {
		return fmt.Errorf("failed to delete dosen: %w", err)
	}

	rows, err := result.RowsAffected()
	if err != nil {
		return fmt.Errorf("failed to get affected rows: %w", err)
	}
	if rows == 0 {
		return fmt.Errorf("dosen not found")
	}

	return nil
}

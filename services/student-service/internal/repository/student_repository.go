package repository

import (
	"database/sql"
	"fmt"
)

type Student struct {
	IDStudent      int32
	NISN           string
	NIK            string
	NamaMahasiswa  string
	JenisKelamin   string
	TempatLahir    string
	TanggalLahir   string
	IDAgama        int32
	EmailPribadi   string
	TeleponSeluler string
	NamaAyah       string
	NamaIbuKandung string
	IsActive       int32
	CreatedAt      string
	UpdatedAt      string
}

type StudentRepository interface {
	Create(student *Student) (*Student, error)
	GetByID(id int32) (*Student, error)
	List(page, pageSize int32, search string) ([]*Student, int32, error)
	Update(student *Student) (*Student, error)
	Delete(id int32) error
}

type studentRepository struct {
	db *sql.DB
}

func NewStudentRepository(db *sql.DB) StudentRepository {
	return &studentRepository{db: db}
}

func (r *studentRepository) Create(student *Student) (*Student, error) {
	query := `
		INSERT INTO students (
			nama_mahasiswa, jenis_kelamin, tempat_lahir, tanggal_lahir,
			id_agama, nik, email_pribadi, telepon_seluler, is_active
		) VALUES (?, ?, ?, ?, ?, ?, ?, ?, 1)
	`

	result, err := r.db.Exec(query,
		student.NamaMahasiswa,
		student.JenisKelamin,
		student.TempatLahir,
		student.TanggalLahir,
		student.IDAgama,
		student.NIK,
		student.EmailPribadi,
		student.TeleponSeluler,
	)
	if err != nil {
		return nil, fmt.Errorf("failed to create student: %w", err)
	}

	id, err := result.LastInsertId()
	if err != nil {
		return nil, fmt.Errorf("failed to get last insert id: %w", err)
	}

	return r.GetByID(int32(id))
}

func (r *studentRepository) GetByID(id int32) (*Student, error) {
	query := `
		SELECT 
			id_student, COALESCE(nisn, ''), COALESCE(nik, ''), nama_mahasiswa,
			jenis_kelamin, COALESCE(tempat_lahir, ''), COALESCE(tanggal_lahir, ''),
			id_agama, COALESCE(email_pribadi, ''), COALESCE(telepon_seluler, ''),
			COALESCE(nama_ayah, ''), COALESCE(nama_ibu_kandung, ''),
			is_active, COALESCE(created_at, ''), COALESCE(updated_at, '')
		FROM students
		WHERE id_student = ? AND is_active = 1
	`

	student := &Student{}
	err := r.db.QueryRow(query, id).Scan(
		&student.IDStudent,
		&student.NISN,
		&student.NIK,
		&student.NamaMahasiswa,
		&student.JenisKelamin,
		&student.TempatLahir,
		&student.TanggalLahir,
		&student.IDAgama,
		&student.EmailPribadi,
		&student.TeleponSeluler,
		&student.NamaAyah,
		&student.NamaIbuKandung,
		&student.IsActive,
		&student.CreatedAt,
		&student.UpdatedAt,
	)
	if err == sql.ErrNoRows {
		return nil, fmt.Errorf("student not found")
	}
	if err != nil {
		return nil, fmt.Errorf("failed to get student: %w", err)
	}

	return student, nil
}

func (r *studentRepository) List(page, pageSize int32, search string) ([]*Student, int32, error) {
	offset := (page - 1) * pageSize

	// Count total
	countQuery := `
		SELECT COUNT(*) FROM students 
		WHERE is_active = 1
		AND (? = '' OR nama_mahasiswa LIKE ? OR nik LIKE ? OR email_pribadi LIKE ?)
	`
	searchPattern := "%" + search + "%"

	var total int32
	err := r.db.QueryRow(countQuery, search, searchPattern, searchPattern, searchPattern).Scan(&total)
	if err != nil {
		return nil, 0, fmt.Errorf("failed to count students: %w", err)
	}

	// Get data
	query := `
		SELECT 
			id_student, COALESCE(nisn, ''), COALESCE(nik, ''), nama_mahasiswa,
			jenis_kelamin, COALESCE(tempat_lahir, ''), COALESCE(tanggal_lahir, ''),
			id_agama, COALESCE(email_pribadi, ''), COALESCE(telepon_seluler, ''),
			COALESCE(nama_ayah, ''), COALESCE(nama_ibu_kandung, ''),
			is_active, COALESCE(created_at, ''), COALESCE(updated_at, '')
		FROM students
		WHERE is_active = 1
		AND (? = '' OR nama_mahasiswa LIKE ? OR nik LIKE ? OR email_pribadi LIKE ?)
		ORDER BY created_at DESC
		LIMIT ? OFFSET ?
	`

	rows, err := r.db.Query(query, search, searchPattern, searchPattern, searchPattern, pageSize, offset)
	if err != nil {
		return nil, 0, fmt.Errorf("failed to list students: %w", err)
	}
	defer rows.Close()

	students := make([]*Student, 0)
	for rows.Next() {
		student := &Student{}
		err := rows.Scan(
			&student.IDStudent,
			&student.NISN,
			&student.NIK,
			&student.NamaMahasiswa,
			&student.JenisKelamin,
			&student.TempatLahir,
			&student.TanggalLahir,
			&student.IDAgama,
			&student.EmailPribadi,
			&student.TeleponSeluler,
			&student.NamaAyah,
			&student.NamaIbuKandung,
			&student.IsActive,
			&student.CreatedAt,
			&student.UpdatedAt,
		)
		if err != nil {
			return nil, 0, fmt.Errorf("failed to scan student: %w", err)
		}
		students = append(students, student)
	}

	return students, total, nil
}

func (r *studentRepository) Update(student *Student) (*Student, error) {
	query := `
		UPDATE students SET
			nama_mahasiswa = ?,
			jenis_kelamin = ?,
			tempat_lahir = ?,
			tanggal_lahir = ?,
			id_agama = ?,
			email_pribadi = ?,
			telepon_seluler = ?
		WHERE id_student = ? AND is_active = 1
	`

	result, err := r.db.Exec(query,
		student.NamaMahasiswa,
		student.JenisKelamin,
		student.TempatLahir,
		student.TanggalLahir,
		student.IDAgama,
		student.EmailPribadi,
		student.TeleponSeluler,
		student.IDStudent,
	)
	if err != nil {
		return nil, fmt.Errorf("failed to update student: %w", err)
	}

	rows, err := result.RowsAffected()
	if err != nil {
		return nil, fmt.Errorf("failed to get affected rows: %w", err)
	}
	if rows == 0 {
		return nil, fmt.Errorf("student not found")
	}

	return r.GetByID(student.IDStudent)
}

func (r *studentRepository) Delete(id int32) error {
	query := `UPDATE students SET is_active = 0 WHERE id_student = ?`
	result, err := r.db.Exec(query, id)
	if err != nil {
		return fmt.Errorf("failed to delete student: %w", err)
	}

	rows, err := result.RowsAffected()
	if err != nil {
		return fmt.Errorf("failed to get affected rows: %w", err)
	}
	if rows == 0 {
		return fmt.Errorf("student not found")
	}

	return nil
}

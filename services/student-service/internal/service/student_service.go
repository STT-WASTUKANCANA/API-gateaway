package service

import (
	"context"
	"time"

	"github.com/STT-WASTUKANCANA/simak/student-service/internal/repository"
	pb "github.com/STT-WASTUKANCANA/simak/student-service/proto"
)

type StudentService struct {
	pb.UnimplementedStudentServiceServer
	repo repository.StudentRepository
}

func NewStudentService(repo repository.StudentRepository) *StudentService {
	return &StudentService{repo: repo}
}

func (s *StudentService) CreateStudent(ctx context.Context, req *pb.CreateStudentRequest) (*pb.StudentResponse, error) {
	student := &repository.Student{
		NamaMahasiswa:  req.NamaMahasiswa,
		JenisKelamin:   req.JenisKelamin,
		TempatLahir:    req.TempatLahir,
		TanggalLahir:   req.TanggalLahir,
		IDAgama:        req.IdAgama,
		NIK:            req.Nik,
		EmailPribadi:   req.EmailPribadi,
		TeleponSeluler: req.TeleponSeluler,
	}

	created, err := s.repo.Create(student)
	if err != nil {
		return nil, err
	}

	return &pb.StudentResponse{
		Student: toProtoStudent(created),
		Message: "Student created successfully",
	}, nil
}

func (s *StudentService) GetStudent(ctx context.Context, req *pb.GetStudentRequest) (*pb.StudentResponse, error) {
	student, err := s.repo.GetByID(req.IdStudent)
	if err != nil {
		return nil, err
	}

	return &pb.StudentResponse{
		Student: toProtoStudent(student),
		Message: "Student retrieved successfully",
	}, nil
}

func (s *StudentService) ListStudents(ctx context.Context, req *pb.ListStudentsRequest) (*pb.ListStudentsResponse, error) {
	page := req.Page
	if page < 1 {
		page = 1
	}
	pageSize := req.PageSize
	if pageSize < 1 || pageSize > 100 {
		pageSize = 10
	}

	students, total, err := s.repo.List(page, pageSize, req.Search)
	if err != nil {
		return nil, err
	}

	protoStudents := make([]*pb.Student, len(students))
	for i, student := range students {
		protoStudents[i] = toProtoStudent(student)
	}

	return &pb.ListStudentsResponse{
		Students: protoStudents,
		Total:    total,
		Page:     page,
		PageSize: pageSize,
	}, nil
}

func (s *StudentService) UpdateStudent(ctx context.Context, req *pb.UpdateStudentRequest) (*pb.StudentResponse, error) {
	student := &repository.Student{
		IDStudent:      req.IdStudent,
		NamaMahasiswa:  req.NamaMahasiswa,
		JenisKelamin:   req.JenisKelamin,
		TempatLahir:    req.TempatLahir,
		TanggalLahir:   req.TanggalLahir,
		IDAgama:        req.IdAgama,
		EmailPribadi:   req.EmailPribadi,
		TeleponSeluler: req.TeleponSeluler,
	}

	updated, err := s.repo.Update(student)
	if err != nil {
		return nil, err
	}

	return &pb.StudentResponse{
		Student: toProtoStudent(updated),
		Message: "Student updated successfully",
	}, nil
}

func (s *StudentService) DeleteStudent(ctx context.Context, req *pb.DeleteStudentRequest) (*pb.DeleteStudentResponse, error) {
	err := s.repo.Delete(req.IdStudent)
	if err != nil {
		return &pb.DeleteStudentResponse{
			Success: false,
			Message: err.Error(),
		}, err
	}

	return &pb.DeleteStudentResponse{
		Success: true,
		Message: "Student deleted successfully",
	}, nil
}

func (s *StudentService) HealthCheck(ctx context.Context, req *pb.HealthCheckRequest) (*pb.HealthCheckResponse, error) {
	return &pb.HealthCheckResponse{
		Status:    "healthy",
		Service:   "student-service",
		Timestamp: time.Now().Format(time.RFC3339),
	}, nil
}

func toProtoStudent(s *repository.Student) *pb.Student {
	return &pb.Student{
		IdStudent:      s.IDStudent,
		Nisn:           s.NISN,
		Nik:            s.NIK,
		NamaMahasiswa:  s.NamaMahasiswa,
		JenisKelamin:   s.JenisKelamin,
		TempatLahir:    s.TempatLahir,
		TanggalLahir:   s.TanggalLahir,
		IdAgama:        s.IDAgama,
		EmailPribadi:   s.EmailPribadi,
		TeleponSeluler: s.TeleponSeluler,
		NamaAyah:       s.NamaAyah,
		NamaIbuKandung: s.NamaIbuKandung,
		IsActive:       s.IsActive,
		CreatedAt:      s.CreatedAt,
		UpdatedAt:      s.UpdatedAt,
	}
}

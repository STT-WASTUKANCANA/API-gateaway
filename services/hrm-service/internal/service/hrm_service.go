package service

import (
	"context"
	"time"

	"github.com/STT-WASTUKANCANA/simak/hrm-service/internal/repository"
	pb "github.com/STT-WASTUKANCANA/simak/hrm-service/proto"
)

type HRMService struct {
	pb.UnimplementedHRMServiceServer
	repo repository.DosenRepository
}

func NewHRMService(repo repository.DosenRepository) *HRMService {
	return &HRMService{repo: repo}
}

func (s *HRMService) CreateDosen(ctx context.Context, req *pb.CreateDosenRequest) (*pb.DosenResponse, error) {
	dosen := &repository.Dosen{
		NIDN:           req.Nidn,
		NamaDosen:      req.NamaDosen,
		GelarDepan:     req.GelarDepan,
		GelarBelakang:  req.GelarBelakang,
		JenisKelamin:   req.JenisKelamin,
		TempatLahir:    req.TempatLahir,
		TanggalLahir:   req.TanggalLahir,
		IDAgama:        req.IdAgama,
		NIK:            req.Nik,
		EmailInstitusi: req.EmailInstitusi,
		TeleponSeluler: req.TeleponSeluler,
	}

	created, err := s.repo.Create(dosen)
	if err != nil {
		return nil, err
	}

	return &pb.DosenResponse{
		Dosen:   toProtoDosen(created),
		Message: "Dosen created successfully",
	}, nil
}

func (s *HRMService) GetDosen(ctx context.Context, req *pb.GetDosenRequest) (*pb.DosenResponse, error) {
	dosen, err := s.repo.GetByID(req.IdDosen)
	if err != nil {
		return nil, err
	}

	return &pb.DosenResponse{
		Dosen:   toProtoDosen(dosen),
		Message: "Dosen retrieved successfully",
	}, nil
}

func (s *HRMService) ListDosen(ctx context.Context, req *pb.ListDosenRequest) (*pb.ListDosenResponse, error) {
	page := req.Page
	if page < 1 {
		page = 1
	}
	pageSize := req.PageSize
	if pageSize < 1 || pageSize > 100 {
		pageSize = 10
	}

	dosenList, total, err := s.repo.List(page, pageSize, req.Search)
	if err != nil {
		return nil, err
	}

	protoDosenList := make([]*pb.Dosen, len(dosenList))
	for i, dosen := range dosenList {
		protoDosenList[i] = toProtoDosen(dosen)
	}

	return &pb.ListDosenResponse{
		DosenList: protoDosenList,
		Total:     total,
		Page:      page,
		PageSize:  pageSize,
	}, nil
}

func (s *HRMService) UpdateDosen(ctx context.Context, req *pb.UpdateDosenRequest) (*pb.DosenResponse, error) {
	dosen := &repository.Dosen{
		IDDosen:        req.IdDosen,
		NamaDosen:      req.NamaDosen,
		GelarDepan:     req.GelarDepan,
		GelarBelakang:  req.GelarBelakang,
		JenisKelamin:   req.JenisKelamin,
		TempatLahir:    req.TempatLahir,
		TanggalLahir:   req.TanggalLahir,
		IDAgama:        req.IdAgama,
		EmailInstitusi: req.EmailInstitusi,
		TeleponSeluler: req.TeleponSeluler,
	}

	updated, err := s.repo.Update(dosen)
	if err != nil {
		return nil, err
	}

	return &pb.DosenResponse{
		Dosen:   toProtoDosen(updated),
		Message: "Dosen updated successfully",
	}, nil
}

func (s *HRMService) DeleteDosen(ctx context.Context, req *pb.DeleteDosenRequest) (*pb.DeleteDosenResponse, error) {
	err := s.repo.Delete(req.IdDosen)
	if err != nil {
		return &pb.DeleteDosenResponse{
			Success: false,
			Message: err.Error(),
		}, err
	}

	return &pb.DeleteDosenResponse{
		Success: true,
		Message: "Dosen deleted successfully",
	}, nil
}

func (s *HRMService) HealthCheck(ctx context.Context, req *pb.HealthCheckRequest) (*pb.HealthCheckResponse, error) {
	return &pb.HealthCheckResponse{
		Status:    "healthy",
		Service:   "hrm-service",
		Timestamp: time.Now().Format(time.RFC3339),
	}, nil
}

func toProtoDosen(d *repository.Dosen) *pb.Dosen {
	return &pb.Dosen{
		IdDosen:        d.IDDosen,
		Nidn:           d.NIDN,
		Nip:            d.NIP,
		Nik:            d.NIK,
		NamaDosen:      d.NamaDosen,
		GelarDepan:     d.GelarDepan,
		GelarBelakang:  d.GelarBelakang,
		JenisKelamin:   d.JenisKelamin,
		TempatLahir:    d.TempatLahir,
		TanggalLahir:   d.TanggalLahir,
		IdAgama:        d.IDAgama,
		EmailInstitusi: d.EmailInstitusi,
		TeleponSeluler: d.TeleponSeluler,
		IsActive:       d.IsActive,
		CreatedAt:      d.CreatedAt,
		UpdatedAt:      d.UpdatedAt,
	}
}

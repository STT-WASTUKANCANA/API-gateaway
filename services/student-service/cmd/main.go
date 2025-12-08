package main

import (
	"fmt"
	"log"
	"net"
	"os"
	"os/signal"
	"syscall"

	"github.com/STT-WASTUKANCANA/simak/student-service/config"
	"github.com/STT-WASTUKANCANA/simak/student-service/internal/repository"
	"github.com/STT-WASTUKANCANA/simak/student-service/internal/service"
	pb "github.com/STT-WASTUKANCANA/simak/student-service/proto"
	"google.golang.org/grpc"
	"google.golang.org/grpc/reflection"
)

func main() {
	// Load configuration
	cfg, err := config.Load()
	if err != nil {
		log.Fatalf("Failed to load config: %v", err)
	}

	// Initialize database
	db, err := config.InitDB(cfg)
	if err != nil {
		log.Fatalf("Failed to connect to database: %v", err)
	}
	defer db.Close()

	log.Println("Connected to database successfully")

	// Initialize repository and service
	studentRepo := repository.NewStudentRepository(db)
	studentService := service.NewStudentService(studentRepo)

	// Create gRPC server
	grpcServer := grpc.NewServer()
	pb.RegisterStudentServiceServer(grpcServer, studentService)

	// Enable reflection for grpcurl
	reflection.Register(grpcServer)

	// Start listening
	lis, err := net.Listen("tcp", fmt.Sprintf(":%s", cfg.ServicePort))
	if err != nil {
		log.Fatalf("Failed to listen: %v", err)
	}

	// Graceful shutdown
	go func() {
		log.Printf("Student Service is running on port %s", cfg.ServicePort)
		if err := grpcServer.Serve(lis); err != nil {
			log.Fatalf("Failed to serve: %v", err)
		}
	}()

	// Wait for interrupt signal
	quit := make(chan os.Signal, 1)
	signal.Notify(quit, syscall.SIGINT, syscall.SIGTERM)
	<-quit

	log.Println("Shutting down Student Service...")
	grpcServer.GracefulStop()
	log.Println("Student Service stopped")
}

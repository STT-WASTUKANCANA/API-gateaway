package main

import (
	"log"
	"os"
	"os/signal"
	"syscall"

	"github.com/STT-WASTUKANCANA/simak/api-gateway/config"
	"github.com/STT-WASTUKANCANA/simak/api-gateway/internal/client"
	"github.com/STT-WASTUKANCANA/simak/api-gateway/internal/handler"
	"github.com/STT-WASTUKANCANA/simak/api-gateway/internal/middleware"
	"github.com/gofiber/fiber/v2"
	"github.com/gofiber/fiber/v2/middleware/cors"
	"github.com/gofiber/fiber/v2/middleware/logger"
	"github.com/gofiber/fiber/v2/middleware/recover"
)

func main() {
	// Load configuration
	cfg, err := config.Load()
	if err != nil {
		log.Fatalf("Failed to load config: %v", err)
	}

	// Initialize gRPC clients
	studentClient, err := client.NewStudentClient(cfg.StudentServiceHost)
	if err != nil {
		log.Fatalf("Failed to create student client: %v", err)
	}
	defer studentClient.Close()

	hrmClient, err := client.NewHRMClient(cfg.HRMServiceHost)
	if err != nil {
		log.Fatalf("Failed to create HRM client: %v", err)
	}
	defer hrmClient.Close()

	// Create Fiber app
	app := fiber.New(fiber.Config{
		ErrorHandler: middleware.ErrorHandler,
	})

	// Global middleware
	app.Use(recover.New())
	app.Use(logger.New())
	app.Use(cors.New(cors.Config{
		AllowOrigins: cfg.CORSAllowedOrigins,
		AllowHeaders: "Origin, Content-Type, Accept, Authorization",
		AllowMethods: "GET, POST, PUT, DELETE, OPTIONS",
	}))

	// Health check
	app.Get("/health", func(c *fiber.Ctx) error {
		return c.JSON(fiber.Map{
			"status":  "healthy",
			"service": "api-gateway",
		})
	})

	// Initialize handlers
	studentHandler := handler.NewStudentHandler(studentClient)
	dosenHandler := handler.NewDosenHandler(hrmClient)

	// API routes v1
	api := app.Group("/api/v1")

	// Student routes
	students := api.Group("/students")
	students.Post("/", studentHandler.CreateStudent)
	students.Get("/", studentHandler.ListStudents)
	students.Get("/:id", studentHandler.GetStudent)
	students.Put("/:id", studentHandler.UpdateStudent)
	students.Delete("/:id", studentHandler.DeleteStudent)

	// Dosen routes
	dosen := api.Group("/dosen")
	dosen.Post("/", dosenHandler.CreateDosen)
	dosen.Get("/", dosenHandler.ListDosen)
	dosen.Get("/:id", dosenHandler.GetDosen)
	dosen.Put("/:id", dosenHandler.UpdateDosen)
	dosen.Delete("/:id", dosenHandler.DeleteDosen)

	// Health check for services
	health := app.Group("/health")
	health.Get("/student", studentHandler.HealthCheck)
	health.Get("/hrm", dosenHandler.HealthCheck)

	// Start server
	go func() {
		log.Printf("API Gateway is running on port %s", cfg.Port)
		if err := app.Listen(":" + cfg.Port); err != nil {
			log.Fatalf("Failed to start server: %v", err)
		}
	}()

	// Graceful shutdown
	quit := make(chan os.Signal, 1)
	signal.Notify(quit, syscall.SIGINT, syscall.SIGTERM)
	<-quit

	log.Println("Shutting down API Gateway...")
	if err := app.Shutdown(); err != nil {
		log.Fatalf("Failed to shutdown gracefully: %v", err)
	}
	log.Println("API Gateway stopped")
}

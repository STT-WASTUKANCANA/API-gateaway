package config

import (
	"os"

	"github.com/joho/godotenv"
)

type Config struct {
	Port               string
	StudentServiceHost string
	HRMServiceHost     string
	JWTSecret          string
	JWTExpiry          string
	Environment        string
	CORSAllowedOrigins string
}

func Load() (*Config, error) {
	// Try to load .env file from multiple possible locations
	godotenv.Load("../.env")    // when run from api-gateway/
	godotenv.Load("../../.env") // when run from api-gateway/cmd/
	godotenv.Load(".env")       // when run from services/

	return &Config{
		Port:               getEnv("API_GATEWAY_PORT", "8080"),
		StudentServiceHost: getEnv("STUDENT_SERVICE_HOST", "localhost:50051"),
		HRMServiceHost:     getEnv("HRM_SERVICE_HOST", "localhost:50052"),
		JWTSecret:          getEnv("JWT_SECRET", "your-secret-key"),
		JWTExpiry:          getEnv("JWT_EXPIRY", "24h"),
		Environment:        getEnv("ENV", "development"),
		CORSAllowedOrigins: getEnv("CORS_ALLOWED_ORIGINS", "*"),
	}, nil
}

func getEnv(key, defaultValue string) string {
	if value := os.Getenv(key); value != "" {
		return value
	}
	return defaultValue
}

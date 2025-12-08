package handler

import (
	"context"
	"strconv"

	"github.com/STT-WASTUKANCANA/simak/api-gateway/internal/client"
	pb "github.com/STT-WASTUKANCANA/simak/api-gateway/proto/student"
	"github.com/gofiber/fiber/v2"
)

type StudentHandler struct {
	client *client.StudentClient
}

func NewStudentHandler(client *client.StudentClient) *StudentHandler {
	return &StudentHandler{client: client}
}

func (h *StudentHandler) CreateStudent(c *fiber.Ctx) error {
	var req pb.CreateStudentRequest
	if err := c.BodyParser(&req); err != nil {
		return c.Status(fiber.StatusBadRequest).JSON(fiber.Map{
			"error": "Invalid request body",
		})
	}

	resp, err := h.client.Client.CreateStudent(context.Background(), &req)
	if err != nil {
		return c.Status(fiber.StatusInternalServerError).JSON(fiber.Map{
			"error": err.Error(),
		})
	}

	return c.Status(fiber.StatusCreated).JSON(fiber.Map{
		"success": true,
		"message": resp.Message,
		"data":    resp.Student,
	})
}

func (h *StudentHandler) GetStudent(c *fiber.Ctx) error {
	id, err := strconv.Atoi(c.Params("id"))
	if err != nil {
		return c.Status(fiber.StatusBadRequest).JSON(fiber.Map{
			"error": "Invalid student ID",
		})
	}

	resp, err := h.client.Client.GetStudent(context.Background(), &pb.GetStudentRequest{
		IdStudent: int32(id),
	})
	if err != nil {
		return c.Status(fiber.StatusNotFound).JSON(fiber.Map{
			"error": err.Error(),
		})
	}

	return c.JSON(fiber.Map{
		"success": true,
		"message": resp.Message,
		"data":    resp.Student,
	})
}

func (h *StudentHandler) ListStudents(c *fiber.Ctx) error {
	page, _ := strconv.Atoi(c.Query("page", "1"))
	pageSize, _ := strconv.Atoi(c.Query("page_size", "10"))
	search := c.Query("search", "")

	resp, err := h.client.Client.ListStudents(context.Background(), &pb.ListStudentsRequest{
		Page:     int32(page),
		PageSize: int32(pageSize),
		Search:   search,
	})
	if err != nil {
		return c.Status(fiber.StatusInternalServerError).JSON(fiber.Map{
			"error": err.Error(),
		})
	}

	return c.JSON(fiber.Map{
		"success": true,
		"data":    resp.Students,
		"meta": fiber.Map{
			"total":     resp.Total,
			"page":      resp.Page,
			"page_size": resp.PageSize,
		},
	})
}

func (h *StudentHandler) UpdateStudent(c *fiber.Ctx) error {
	id, err := strconv.Atoi(c.Params("id"))
	if err != nil {
		return c.Status(fiber.StatusBadRequest).JSON(fiber.Map{
			"error": "Invalid student ID",
		})
	}

	var req pb.UpdateStudentRequest
	if err := c.BodyParser(&req); err != nil {
		return c.Status(fiber.StatusBadRequest).JSON(fiber.Map{
			"error": "Invalid request body",
		})
	}
	req.IdStudent = int32(id)

	resp, err := h.client.Client.UpdateStudent(context.Background(), &req)
	if err != nil {
		return c.Status(fiber.StatusInternalServerError).JSON(fiber.Map{
			"error": err.Error(),
		})
	}

	return c.JSON(fiber.Map{
		"success": true,
		"message": resp.Message,
		"data":    resp.Student,
	})
}

func (h *StudentHandler) DeleteStudent(c *fiber.Ctx) error {
	id, err := strconv.Atoi(c.Params("id"))
	if err != nil {
		return c.Status(fiber.StatusBadRequest).JSON(fiber.Map{
			"error": "Invalid student ID",
		})
	}

	resp, err := h.client.Client.DeleteStudent(context.Background(), &pb.DeleteStudentRequest{
		IdStudent: int32(id),
	})
	if err != nil {
		return c.Status(fiber.StatusInternalServerError).JSON(fiber.Map{
			"error": err.Error(),
		})
	}

	return c.JSON(fiber.Map{
		"success": resp.Success,
		"message": resp.Message,
	})
}

func (h *StudentHandler) HealthCheck(c *fiber.Ctx) error {
	resp, err := h.client.Client.HealthCheck(context.Background(), &pb.HealthCheckRequest{})
	if err != nil {
		return c.Status(fiber.StatusServiceUnavailable).JSON(fiber.Map{
			"status": "unhealthy",
			"error":  err.Error(),
		})
	}

	return c.JSON(fiber.Map{
		"status":    resp.Status,
		"service":   resp.Service,
		"timestamp": resp.Timestamp,
	})
}

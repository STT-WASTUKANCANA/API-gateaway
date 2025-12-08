package handler

import (
	"context"
	"strconv"

	"github.com/STT-WASTUKANCANA/simak/api-gateway/internal/client"
	pb "github.com/STT-WASTUKANCANA/simak/api-gateway/proto/hrm"
	"github.com/gofiber/fiber/v2"
)

type DosenHandler struct {
	client *client.HRMClient
}

func NewDosenHandler(client *client.HRMClient) *DosenHandler {
	return &DosenHandler{client: client}
}

func (h *DosenHandler) CreateDosen(c *fiber.Ctx) error {
	var req pb.CreateDosenRequest
	if err := c.BodyParser(&req); err != nil {
		return c.Status(fiber.StatusBadRequest).JSON(fiber.Map{
			"error": "Invalid request body",
		})
	}

	resp, err := h.client.Client.CreateDosen(context.Background(), &req)
	if err != nil {
		return c.Status(fiber.StatusInternalServerError).JSON(fiber.Map{
			"error": err.Error(),
		})
	}

	return c.Status(fiber.StatusCreated).JSON(fiber.Map{
		"success": true,
		"message": resp.Message,
		"data":    resp.Dosen,
	})
}

func (h *DosenHandler) GetDosen(c *fiber.Ctx) error {
	id, err := strconv.Atoi(c.Params("id"))
	if err != nil {
		return c.Status(fiber.StatusBadRequest).JSON(fiber.Map{
			"error": "Invalid dosen ID",
		})
	}

	resp, err := h.client.Client.GetDosen(context.Background(), &pb.GetDosenRequest{
		IdDosen: int32(id),
	})
	if err != nil {
		return c.Status(fiber.StatusNotFound).JSON(fiber.Map{
			"error": err.Error(),
		})
	}

	return c.JSON(fiber.Map{
		"success": true,
		"message": resp.Message,
		"data":    resp.Dosen,
	})
}

func (h *DosenHandler) ListDosen(c *fiber.Ctx) error {
	page, _ := strconv.Atoi(c.Query("page", "1"))
	pageSize, _ := strconv.Atoi(c.Query("page_size", "10"))
	search := c.Query("search", "")

	resp, err := h.client.Client.ListDosen(context.Background(), &pb.ListDosenRequest{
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
		"data":    resp.DosenList,
		"meta": fiber.Map{
			"total":     resp.Total,
			"page":      resp.Page,
			"page_size": resp.PageSize,
		},
	})
}

func (h *DosenHandler) UpdateDosen(c *fiber.Ctx) error {
	id, err := strconv.Atoi(c.Params("id"))
	if err != nil {
		return c.Status(fiber.StatusBadRequest).JSON(fiber.Map{
			"error": "Invalid dosen ID",
		})
	}

	var req pb.UpdateDosenRequest
	if err := c.BodyParser(&req); err != nil {
		return c.Status(fiber.StatusBadRequest).JSON(fiber.Map{
			"error": "Invalid request body",
		})
	}
	req.IdDosen = int32(id)

	resp, err := h.client.Client.UpdateDosen(context.Background(), &req)
	if err != nil {
		return c.Status(fiber.StatusInternalServerError).JSON(fiber.Map{
			"error": err.Error(),
		})
	}

	return c.JSON(fiber.Map{
		"success": true,
		"message": resp.Message,
		"data":    resp.Dosen,
	})
}

func (h *DosenHandler) DeleteDosen(c *fiber.Ctx) error {
	id, err := strconv.Atoi(c.Params("id"))
	if err != nil {
		return c.Status(fiber.StatusBadRequest).JSON(fiber.Map{
			"error": "Invalid dosen ID",
		})
	}

	resp, err := h.client.Client.DeleteDosen(context.Background(), &pb.DeleteDosenRequest{
		IdDosen: int32(id),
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

func (h *DosenHandler) HealthCheck(c *fiber.Ctx) error {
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

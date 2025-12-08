package client

import (
	pb "github.com/STT-WASTUKANCANA/simak/api-gateway/proto/hrm"
	"google.golang.org/grpc"
	"google.golang.org/grpc/credentials/insecure"
)

type HRMClient struct {
	conn   *grpc.ClientConn
	Client pb.HRMServiceClient
}

func NewHRMClient(address string) (*HRMClient, error) {
	conn, err := grpc.Dial(address, grpc.WithTransportCredentials(insecure.NewCredentials()))
	if err != nil {
		return nil, err
	}

	return &HRMClient{
		conn:   conn,
		Client: pb.NewHRMServiceClient(conn),
	}, nil
}

func (c *HRMClient) Close() error {
	return c.conn.Close()
}

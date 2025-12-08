package client

import (
	pb "github.com/STT-WASTUKANCANA/simak/api-gateway/proto/student"
	"google.golang.org/grpc"
	"google.golang.org/grpc/credentials/insecure"
)

type StudentClient struct {
	conn   *grpc.ClientConn
	Client pb.StudentServiceClient
}

func NewStudentClient(address string) (*StudentClient, error) {
	conn, err := grpc.Dial(address, grpc.WithTransportCredentials(insecure.NewCredentials()))
	if err != nil {
		return nil, err
	}

	return &StudentClient{
		conn:   conn,
		Client: pb.NewStudentServiceClient(conn),
	}, nil
}

func (c *StudentClient) Close() error {
	return c.conn.Close()
}

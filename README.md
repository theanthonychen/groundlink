# groundlink

A small satellite ground segment in Go: a simulated spacecraft and a ground
C2 service exchanging CCSDS Space Packets, with commands queued until the
satellite is in view of the ground station.

Status: work in progress.

### generated code
Everything in `gen/` is generated from `proto/` by make proto (buf generate with protoc-gen-go and protoc-gen-go-grpc).

It's been committed for readability and being able to `go build` with just this repo. In a team project, I would not commit generated code.


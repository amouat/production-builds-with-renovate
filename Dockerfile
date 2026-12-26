# syntax=docker/dockerfile:1
FROM cgr.dev/chainguard/go:latest-dev@sha256:c7139c28eaa31c9234d5b99901d2ad2f625d02a977b40e1035963bbf46004d09 AS builder

WORKDIR /work

COPY go.mod /work/
COPY cmd /work/cmd
COPY internal /work/internal

RUN CGO_ENABLED=0 go build -o hello ./cmd/server

FROM cgr.dev/chainguard/static:latest@sha256:d44809cee093b550944c1f666ff13301f92484bfdd2e53ecaac82b5b6f89647d
COPY --from=builder /work/hello /hello

ENTRYPOINT ["/hello"]

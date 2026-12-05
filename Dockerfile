# syntax=docker/dockerfile:1
FROM cgr.dev/chainguard/go:latest-dev@sha256:a9338addb6bd9d3fe5b19c1a2ab1202d2ba4bd7cf176b4d1b323a89dd4c4bc45 AS builder

WORKDIR /work

COPY go.mod /work/
COPY cmd /work/cmd
COPY internal /work/internal

RUN CGO_ENABLED=0 go build -o hello ./cmd/server

FROM cgr.dev/chainguard/static:latest@sha256:d44809cee093b550944c1f666ff13301f92484bfdd2e53ecaac82b5b6f89647d
COPY --from=builder /work/hello /hello

ENTRYPOINT ["/hello"]

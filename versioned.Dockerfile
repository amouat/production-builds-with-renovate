# For testing versioning of images with private registry
FROM cgr.dev/chainguard.edu/go:1.25.3 AS builder

WORKDIR /work

COPY go.mod /work/
COPY cmd /work/cmd
COPY internal /work/internal

RUN CGO_ENABLED=0 go build -o hello ./cmd/server

FROM cgr.dev/chainguard/static:latest@sha256:218b3cb8fca3cd3a092905bf31228eaa4f1f9e5c3034ebfb3939e2661b2fec44
COPY --from=builder /work/hello /hello

ENTRYPOINT ["/hello"]

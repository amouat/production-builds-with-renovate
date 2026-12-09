# For testing versioning of images with private registry
FROM cgr.dev/chainguard.edu/go:1.27.5@sha256:53bfd9e0229c83387d7bb16b70297f2d02427efb046933f83bf9d57880dd65a0 AS builder

WORKDIR /work

COPY go.mod /work/
COPY cmd /work/cmd
COPY internal /work/internal

RUN CGO_ENABLED=0 go build -o hello ./cmd/server

FROM cgr.dev/chainguard/static:latest@sha256:d44809cee093b550944c1f666ff13301f92484bfdd2e53ecaac82b5b6f89647d
COPY --from=builder /work/hello /hello

ENTRYPOINT ["/hello"]

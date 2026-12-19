# Build from the repository root:  docker build -f backend/checker/Dockerfile .
FROM golang:1.27-alpine@sha256:8a75a689dd0c842764e6df05ff6d8a06fd2c2824f3668352f747bef28e6b39fa AS build
WORKDIR /src
COPY backend/go.mod backend/go.sum ./
RUN go mod download
COPY backend/cmd/checker ./cmd/checker
COPY backend/internal/checker ./internal/checker
COPY backend/internal/paths ./internal/paths
COPY backend/internal/proc ./internal/proc
COPY backend/internal/textutil ./internal/textutil
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /checker ./cmd/checker

# check.sh scripts are bash and talk to the lab's Docker through docker-cli.
FROM alpine:3.24@sha256:f59abe656b692d901e184be3445e084786602108599d2a51d229c0f5a48c71bf
RUN apk add --no-cache bash docker-cli
COPY backend/lib.sh /lab/lib.sh
COPY --from=build /checker /lab/checker
ENV DOCKER_HOST=unix:///run/dind/docker.sock
CMD ["/lab/checker"]

# Build from the repository root:  docker build -f backend/auth/Dockerfile .
FROM golang:1.27-alpine@sha256:8a75a689dd0c842764e6df05ff6d8a06fd2c2824f3668352f747bef28e6b39fa AS build
WORKDIR /src
COPY backend/go.mod backend/go.sum ./
RUN go mod download
COPY backend/cmd/auth ./cmd/auth
COPY backend/internal/auth ./internal/auth
COPY backend/internal/progress ./internal/progress
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /auth ./cmd/auth

FROM scratch
COPY --from=build /auth /auth
USER 65534:65534
ENTRYPOINT ["/auth"]

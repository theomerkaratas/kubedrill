# Build from the repository root:  docker build -f backend/env/Dockerfile .
# The helm binary, in a stage of its own so that Dependabot can update the image.
FROM alpine/helm:4.3.3@sha256:7a67b35df96f2ebc295072d4748a82853224c8ea70eed5aaddc107482d0589ba AS helm

FROM golang:1.27-alpine@sha256:8a75a689dd0c842764e6df05ff6d8a06fd2c2824f3668352f747bef28e6b39fa AS build
WORKDIR /src
COPY backend/go.mod backend/go.sum ./
RUN go mod download
COPY backend/cmd/env ./cmd/env
COPY backend/internal/env ./internal/env
COPY backend/internal/content ./internal/content
COPY backend/internal/paths ./internal/paths
COPY backend/internal/proc ./internal/proc
COPY backend/internal/textutil ./internal/textutil
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /env ./cmd/env

FROM docker:29-dind@sha256:13e787938caa6db4659ffe840640dddf1c406e2cff139d315df75c3407345ca5
RUN apk add --no-cache bash kind
COPY --from=helm /usr/bin/helm /lab/bin/helm
COPY --from=build /env /lab/env
COPY VERSION /lab/VERSION
COPY backend/lib.sh backend/env/kind.yaml backend/env/kind-single.yaml backend/env/entrypoint.sh backend/env/firewall.sh /lab/
ENV DOCKER_HOST=unix:///run/dind/docker.sock \
    DOCKER_TLS_CERTDIR="" \
    NODE_IMAGE=kindest/node:v1.35.0
ENTRYPOINT ["bash", "/lab/entrypoint.sh"]

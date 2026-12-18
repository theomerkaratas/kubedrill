# Build from the repository root:  docker build -f backend/env/Dockerfile .
FROM docker:29-dind
RUN apk add --no-cache bash python3 py3-aiohttp kind
COPY --from=alpine/helm:3.19.0 /usr/bin/helm /lab/bin/helm
COPY VERSION /lab/VERSION
COPY backend/lib.sh backend/paths.py backend/content.py backend/env/server.py backend/env/lifecycle.py backend/env/parallel.py backend/env/usage.py backend/env/kind.yaml backend/env/entrypoint.sh backend/env/firewall.sh /lab/
ENV DOCKER_HOST=unix:///run/dind/docker.sock \
    DOCKER_TLS_CERTDIR="" \
    NODE_IMAGE=kindest/node:v1.35.0
ENTRYPOINT ["bash", "/lab/entrypoint.sh"]

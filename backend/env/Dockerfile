# Build from the repository root:  docker build -f backend/env/Dockerfile .
# The helm binary, in a stage of its own so that Dependabot can update the image.
FROM alpine/helm:3.19.0@sha256:aef9b56f64e866207d9591d0abd8f6d767b36aadd12edf68f8a719716d9d29c9 AS helm

FROM docker:29-dind@sha256:13e787938caa6db4659ffe840640dddf1c406e2cff139d315df75c3407345ca5
RUN apk add --no-cache bash python3 py3-aiohttp kind
COPY --from=helm /usr/bin/helm /lab/bin/helm
COPY VERSION /lab/VERSION
COPY backend/lib.sh backend/paths.py backend/content.py backend/env/server.py backend/env/lifecycle.py backend/env/parallel.py backend/env/usage.py backend/env/kind.yaml backend/env/entrypoint.sh backend/env/firewall.sh /lab/
ENV DOCKER_HOST=unix:///run/dind/docker.sock \
    DOCKER_TLS_CERTDIR="" \
    NODE_IMAGE=kindest/node:v1.35.0
ENTRYPOINT ["bash", "/lab/entrypoint.sh"]

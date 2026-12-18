# Build from the repository root:  docker build -f backend/checker/Dockerfile .
FROM python:3.12-alpine@sha256:3ed2b2d6f92e4b4fce1ae0ea0e6759f05799626387ec288962e947565ab7d3dc
RUN apk add --no-cache bash docker-cli
COPY backend/lib.sh backend/paths.py backend/checker/server.py backend/checker/clusters.py /lab/
ENV DOCKER_HOST=unix:///run/dind/docker.sock
CMD ["python3", "/lab/server.py"]

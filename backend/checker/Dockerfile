# Build from the repository root:  docker build -f backend/checker/Dockerfile .
FROM python:3.12-alpine
RUN apk add --no-cache bash docker-cli
COPY backend/lib.sh backend/paths.py backend/checker/server.py backend/checker/clusters.py /lab/
COPY questions /questions
ENV DOCKER_HOST=unix:///run/dind/docker.sock
CMD ["python3", "/lab/server.py"]

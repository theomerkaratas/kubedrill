# Build from the repository root:  docker build -f backend/auth/Dockerfile .
FROM python:3.15-slim@sha256:b70a7fb3e60ceaf202ec9643be7d05cfddd334840ec58c54cda64242d743e41d
COPY backend/auth/requirements.txt /app/
RUN pip install --no-cache-dir -r /app/requirements.txt
COPY backend/auth/server.py /app/
USER nobody
CMD ["python3", "-u", "/app/server.py"]

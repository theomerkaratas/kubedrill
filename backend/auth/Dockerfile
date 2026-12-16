# Build from the repository root:  docker build -f backend/auth/Dockerfile .
FROM python:3.12-slim
COPY backend/auth/requirements.txt /app/
RUN pip install --no-cache-dir -r /app/requirements.txt
COPY backend/auth/server.py /app/
USER nobody
CMD ["python3", "-u", "/app/server.py"]

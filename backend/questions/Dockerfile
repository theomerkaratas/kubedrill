# The questions and exams, as their own image. Build from the repository root:
#   docker build -f backend/questions/Dockerfile .
# It runs once when the lab starts and copies them into the volume that the frontend, env
# and checker mount at /questions. It has no process of its own afterwards.
FROM alpine:3.25@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e
COPY questions /questions
# Names this exact content. The copy is skipped when the volume already holds it.
RUN find /questions -type f | LC_ALL=C sort | xargs sha256sum | sha256sum | cut -d' ' -f1 > /fingerprint
COPY backend/questions/sync.sh /sync.sh
ENTRYPOINT ["sh", "/sync.sh"]

# The questions and exams, as their own image. Build from the repository root:
#   docker build -f backend/questions/Dockerfile .
# It runs once when the lab starts and copies them into the volume that the frontend, env
# and checker mount at /questions. It has no process of its own afterwards.
FROM alpine:3.24@sha256:f59abe656b692d901e184be3445e084786602108599d2a51d229c0f5a48c71bf
COPY questions /questions
# Names this exact content. The copy is skipped when the volume already holds it.
RUN find /questions -type f | LC_ALL=C sort | xargs sha256sum | sha256sum | cut -d' ' -f1 > /fingerprint
COPY backend/questions/sync.sh /sync.sh
ENTRYPOINT ["sh", "/sync.sh"]

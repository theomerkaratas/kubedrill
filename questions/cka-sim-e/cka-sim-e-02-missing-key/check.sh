source /questions/_shared/exam.sh
eq "The ConfigMap has SMTP_HOST" e-notify configmap/notifier-config '{.data.SMTP_HOST}' mail.internal
eq "The existing key is still there" e-notify configmap/notifier-config '{.data.SMTP_PORT}' 587
eq "The Deployment was not changed" e-notify deploy/notifier '{.metadata.generation}' 1
eq "The Pod is ready" e-notify deploy/notifier '{.status.readyReplicas}' 1

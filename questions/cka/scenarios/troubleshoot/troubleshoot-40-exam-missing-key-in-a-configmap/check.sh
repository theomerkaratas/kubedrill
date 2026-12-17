source /questions/_shared/exam.sh
eq "The key exists" tx-mailer configmap/mailer-config '{.data.SMTP_HOST}' smtp.internal
up "mailer is ready" tx-mailer deployment/mailer

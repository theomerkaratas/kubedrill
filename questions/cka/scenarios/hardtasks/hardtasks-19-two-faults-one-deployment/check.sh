source /questions/_shared/constraint.sh
eq "Image busybox:1.36" hard-mailer deploy/mailer '{.spec.template.spec.containers[0].image}' busybox:1.36
up "mailer is running" hard-mailer deploy/mailer
run "SMTP_PASSWORD comes through" '[ "$(kubectl -n hard-mailer exec deploy/mailer -- printenv SMTP_PASSWORD)" = lab-only-value ]'
frozen "Secret smtp was not touched" h19s secret/smtp hard-mailer '{.metadata.uid} {.data}'
frozen "Same Deployment" h19d deploy/mailer hard-mailer '{.metadata.uid}'

source /questions/_shared/exam.sh
soon "mailer sees the host" '[ "$(kubectl -n troubleshoot-54 exec mailer -- printenv SMTP)" = mail.local ]'

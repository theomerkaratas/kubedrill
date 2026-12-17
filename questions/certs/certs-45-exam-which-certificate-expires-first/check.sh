source /questions/_shared/exam.sh
run "The right file is named" '[ "$(tr -d "[:space:]" < /course/certs-45/first)" = queue.crt ]'

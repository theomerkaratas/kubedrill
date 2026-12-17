source /questions/_shared/exam.sh
run "The right key is named" '[ "$(tr -d "[:space:]" < /course/certs-46/match)" = k2.pem ]'

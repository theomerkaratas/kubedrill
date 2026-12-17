source /questions/_shared/exam.sh
run "It is b.key" '[ "$(xargs < /course/certs/56/answer.txt)" = b.key ]'

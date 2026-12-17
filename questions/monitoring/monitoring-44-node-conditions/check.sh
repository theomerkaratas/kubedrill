source /questions/_shared/exam.sh
run "It is True" '[ "$(xargs < /course/monitoring/44/ready.txt)" = True ]'

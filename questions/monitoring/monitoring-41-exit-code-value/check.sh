source /questions/_shared/exam.sh
run "It is 42" '[ "$(xargs < /course/monitoring/41/code.txt)" = 42 ]'

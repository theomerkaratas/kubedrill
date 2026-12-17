source /questions/_shared/exam.sh
run "The total is 896Mi" '[ "$(xargs < /course/resources/10/total.txt)" = 896Mi ]'

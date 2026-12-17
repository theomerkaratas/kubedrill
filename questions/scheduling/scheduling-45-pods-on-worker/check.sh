source /questions/_shared/exam.sh
run "Only left is listed" '[ "$(xargs < /course/scheduling/45/pods.txt)" = left ]'

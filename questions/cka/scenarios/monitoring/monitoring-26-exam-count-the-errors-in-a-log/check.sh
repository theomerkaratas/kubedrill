source /questions/_shared/exam.sh
run "The count is 4" '[ "$(tr -d "[:space:]" < /course/monitoring-26/errors)" = 4 ]'

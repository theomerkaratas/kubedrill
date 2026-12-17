source /questions/_shared/exam.sh
run "It is jumpy" '[ "$(xargs < /course/monitoring/40/worst.txt)" = jumpy ]'

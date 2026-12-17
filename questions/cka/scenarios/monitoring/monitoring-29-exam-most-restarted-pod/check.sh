source /questions/_shared/exam.sh
run "The right Pod is named" '[ "$(tr -d "[:space:]" < /course/monitoring-29/pod)" = thumbs ]'

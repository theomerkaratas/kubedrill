source /questions/_shared/exam.sh
run "Header and both rows" '[ "$(xargs < /course/monitoring/45/images.txt)" = "NAME IMAGE new nginx:1.27-alpine old nginx:1.25-alpine" ]'

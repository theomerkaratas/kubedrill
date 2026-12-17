source /questions/_shared/exam.sh
run "Only good is listed" '[ "$(xargs < /course/volume/42/bound.txt)" = good ]'

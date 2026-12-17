source /questions/_shared/exam.sh
run "Lines 196 to 200" '[ "$(xargs < /course/monitoring/36/tail.txt)" = "line 196 line 197 line 198 line 199 line 200" ]'

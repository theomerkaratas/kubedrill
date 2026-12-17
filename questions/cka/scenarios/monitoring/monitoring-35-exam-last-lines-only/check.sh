source /questions/_shared/exam.sh
run "20 lines" '[ "$(wc -l < /course/monitoring-35/tail.log)" = 20 ]'
run "They are the last ones" 'grep -qx "row 5000" /course/monitoring-35/tail.log && grep -qx "row 4981" /course/monitoring-35/tail.log'

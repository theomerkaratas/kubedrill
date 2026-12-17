source /questions/_shared/exam.sh
run "The script sorts by time" "grep -Eq 'sort-by[= ].*(creationTimestamp|lastTimestamp)' /course/monitoring-30/events.sh"
run "The script works" 'bash /course/monitoring-30/events.sh'

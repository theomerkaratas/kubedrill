source /questions/_shared/exam.sh
run "The events of hello are saved" 'grep -q "pod/hello" /course/monitoring/42/events.txt'

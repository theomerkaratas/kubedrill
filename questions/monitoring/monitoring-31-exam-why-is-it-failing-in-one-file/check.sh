source /questions/_shared/exam.sh
run "It has warnings about banner" 'grep -q "pod/banner" /course/monitoring-31/warnings && grep -q Warning /course/monitoring-31/warnings'
run "It has no Normal events" '! grep -q " Normal " /course/monitoring-31/warnings'

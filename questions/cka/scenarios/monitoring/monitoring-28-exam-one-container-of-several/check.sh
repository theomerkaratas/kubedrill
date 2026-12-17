source /questions/_shared/exam.sh
run "It is the proxy log" 'grep -q "upstream connected" /course/monitoring-28/proxy.log'
run "It is only the proxy log" '! grep -q "app booted" /course/monitoring-28/proxy.log'

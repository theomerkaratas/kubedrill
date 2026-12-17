source /questions/_shared/exam.sh
run "The log of the crashed instance is saved" 'grep -q "fatal: ledger locked" /course/monitoring-27/previous.log'

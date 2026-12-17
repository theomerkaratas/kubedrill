source /questions/_shared/exam.sh
run "The audit log, not the app log" '[ "$(cat /course/monitoring/38/audit.txt)" = "audit trail opened" ]'

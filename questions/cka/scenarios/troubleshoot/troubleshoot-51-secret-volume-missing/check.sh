source /questions/_shared/exam.sh
soon "gate is running" '[ "$(kubectl -n troubleshoot-51 get pod gate -o jsonpath="{.status.phase}")" = Running ]'

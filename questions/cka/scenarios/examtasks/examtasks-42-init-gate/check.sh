source /questions/_shared/exam.sh
soon "app is running" '[ "$(kubectl -n examtasks-42 get pod app -o jsonpath="{.status.phase}")" = Running ]'

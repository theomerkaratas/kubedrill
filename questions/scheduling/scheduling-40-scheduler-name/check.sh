source /questions/_shared/exam.sh
soon "orphan is running" '[ "$(kubectl -n scheduling-40 get pod orphan -o jsonpath="{.status.phase}")" = Running ]'

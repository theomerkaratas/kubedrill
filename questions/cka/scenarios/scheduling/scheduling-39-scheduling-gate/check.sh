source /questions/_shared/exam.sh
soon "launch is running" '[ "$(kubectl -n scheduling-39 get pod launch -o jsonpath="{.status.phase}")" = Running ]'

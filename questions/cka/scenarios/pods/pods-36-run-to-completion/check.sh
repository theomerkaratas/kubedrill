source /questions/_shared/exam.sh
soon "It succeeded" '[ "$(kubectl -n pods-36 get pod migration -o jsonpath="{.status.phase}")" = Succeeded ]'

source /questions/_shared/exam.sh
soon "invoice is running" '[ "$(kubectl -n sx-legacy get pod invoice -o jsonpath={.status.phase})" = Running ]'

source /questions/_shared/exam.sh
soon "report-runner is running" '[ "$(kubectl -n j-report get pod report-runner -o jsonpath="{.status.phase}")" = Running ]'
run "No node was relabelled" '[ -z "$(kubectl get nodes -l disk-class=ultrafast -o name)" ]'

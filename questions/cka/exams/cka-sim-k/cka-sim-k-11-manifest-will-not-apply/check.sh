source /questions/_shared/exam.sh
eq "CPU limit is unchanged" k-ledger pod/ledger-app '{.spec.containers[0].resources.limits.cpu}' 200m
eq "Memory limit is unchanged" k-ledger pod/ledger-app '{.spec.containers[0].resources.limits.memory}' 128Mi
soon "The Pod is running" '[ "$(kubectl -n k-ledger get pod ledger-app -o jsonpath="{.status.phase}")" = Running ]'

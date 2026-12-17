source /questions/_shared/exam.sh
run "It is denied" '[ "$(kubectl get csr certs-55-suspicious -o jsonpath="{.status.conditions[?(@.type==\"Denied\")].status}")" = True ]'

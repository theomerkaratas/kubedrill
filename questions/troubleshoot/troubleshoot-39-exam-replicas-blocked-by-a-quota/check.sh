source /questions/_shared/exam.sh
eq "Still 4 replicas wanted" tx-team deployment/worker '{.spec.replicas}' 4
soon "4 replicas are ready" '[ "$(kubectl -n tx-team get deploy worker -o jsonpath={.status.readyReplicas})" = 4 ]'

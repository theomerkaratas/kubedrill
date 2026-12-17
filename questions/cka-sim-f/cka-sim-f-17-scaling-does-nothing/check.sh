source /questions/_shared/exam.sh
eq "edge-proxy is scaled to 3" f-scale deploy/edge-proxy '{.spec.replicas}' 3
soon "All 3 replicas are ready" '[ "$(kubectl -n f-scale get deploy edge-proxy -o jsonpath="{.status.readyReplicas}")" = 3 ]'

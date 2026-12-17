source /questions/_shared/exam.sh
lab() { local i; for i in 1 2 3 4 5 6; do on kube-scale "$1" && return 0; sleep 5; done; return 1; }

check "edge-proxy is scaled to 3" on kube-scale '[ "$(kubectl --request-timeout=10s -n f-scale get deploy edge-proxy -o jsonpath="{.spec.replicas}")" = 3 ]'
check "All 3 replicas are ready" lab '[ "$(kubectl --request-timeout=10s -n f-scale get deploy edge-proxy -o jsonpath="{.status.readyReplicas}")" = 3 ]'

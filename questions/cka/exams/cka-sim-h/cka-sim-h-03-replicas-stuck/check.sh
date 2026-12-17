source /questions/_shared/exam.sh
lab() { local i; for i in 1 2 3 4 5 6 7 8; do on kube-new "export KUBECONFIG=/etc/kubernetes/admin.conf; $1" && return 0; sleep 6; done; return 1; }

check "Deployment ledger-api is scaled to 2" lab '[ "$(kubectl get deploy ledger-api -o jsonpath="{.spec.replicas}")" = 2 ]'
check "Current count is 2" lab '[ "$(kubectl get deploy ledger-api -o jsonpath="{.status.replicas}")" = 2 ]'

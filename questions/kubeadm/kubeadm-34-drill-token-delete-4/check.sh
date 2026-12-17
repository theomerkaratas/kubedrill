source /questions/_shared/learn.sh
t1() { [ -z "$(kubectl -n kube-system get secret bootstrap-token-leak04 -o name --ignore-not-found)" ] && kubectl get namespace drkum34; }
check "Token leak04 is gone" t1

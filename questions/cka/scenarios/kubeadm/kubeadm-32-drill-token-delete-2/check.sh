source /questions/_shared/learn.sh
t1() { [ -z "$(kubectl -n kube-system get secret bootstrap-token-leak02 -o name --ignore-not-found)" ] && kubectl get namespace drkum32; }
check "Token leak02 is gone" t1

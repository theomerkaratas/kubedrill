source /questions/_shared/learn.sh
t1() { [ -z "$(kubectl -n kube-system get secret bootstrap-token-leak01 -o name --ignore-not-found)" ] && kubectl get namespace drkum31; }
check "Token leak01 is gone" t1

source /questions/_shared/learn.sh
t1() { [ -z "$(kubectl -n kube-system get secret bootstrap-token-leak03 -o name --ignore-not-found)" ] && kubectl get namespace drkum33; }
check "Token leak03 is gone" t1

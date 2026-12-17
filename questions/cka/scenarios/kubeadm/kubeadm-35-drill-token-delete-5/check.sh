source /questions/_shared/learn.sh
t1() { [ -z "$(kubectl -n kube-system get secret bootstrap-token-leak05 -o name --ignore-not-found)" ] && kubectl get namespace drkum35; }
check "Token leak05 is gone" t1

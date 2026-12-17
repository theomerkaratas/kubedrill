source /questions/_shared/learn.sh
t1() { [ -z "$(kubectl -n drapi23 get serviceaccounts ghost -o name --ignore-not-found)" ] && kubectl get namespace drapi23; }
check "ServiceAccount ghost is gone" t1

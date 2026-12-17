source /questions/_shared/learn.sh
t1() { [ -z "$(kubectl -n drapi24 get services legacy -o name --ignore-not-found)" ] && kubectl get namespace drapi24; }
check "Service legacy is gone" t1

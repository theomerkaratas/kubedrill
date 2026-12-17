source /questions/_shared/learn.sh
t1() { [ -z "$(kubectl -n drapi22 get secrets stale -o name --ignore-not-found)" ] && kubectl get namespace drapi22; }
check "Secret stale is gone" t1

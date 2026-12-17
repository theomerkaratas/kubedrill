source /questions/_shared/learn.sh
t1() { [ -z "$(kubectl -n drapi21 get configmaps old -o name --ignore-not-found)" ] && kubectl get namespace drapi21; }
check "ConfigMap old is gone" t1

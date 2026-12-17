source /questions/_shared/learn.sh
t1() { [ -z "$(kubectl -n drapi25 get configmaps draft -o name --ignore-not-found)" ] && kubectl get namespace drapi25; }
check "ConfigMap draft is gone" t1

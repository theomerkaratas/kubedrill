source /questions/_shared/learn.sh
can() { [ "$(kubectl auth can-i "$1" "$2" -n "${3:-project-otter}" --as=system:serviceaccount:project-otter:importer 2>/dev/null)" = yes ]; }
cannot() { kubectl -n project-otter get serviceaccount importer >/dev/null && ! can "$@"; }
check "Role importer exists" kubectl -n project-otter get role importer
check "RoleBinding importer exists" kubectl -n project-otter get rolebinding importer
check "It can create configmaps" can create configmaps
check "It can create secrets" can create secrets
check "It cannot read configmaps" cannot get configmaps
check "It cannot delete secrets" cannot delete secrets
check "It cannot create configmaps in other Namespaces" cannot create configmaps default

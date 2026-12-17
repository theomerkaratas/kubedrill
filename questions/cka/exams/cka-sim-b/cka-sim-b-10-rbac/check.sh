source /questions/_shared/learn.sh
can() { [ "$(kubectl auth can-i "$1" "$2" -n "${3:-project-badger}" --as=system:serviceaccount:project-badger:builder 2>/dev/null)" = yes ]; }
cannot() { kubectl -n project-badger get serviceaccount builder >/dev/null && ! can "$@"; }
check "Role builder exists" kubectl -n project-badger get role builder
check "RoleBinding builder exists" kubectl -n project-badger get rolebinding builder
check "It can create pods" can create pods
check "It can create services" can create services
check "It cannot read pods" cannot get pods
check "It cannot delete services" cannot delete services
check "It cannot create pods in other Namespaces" cannot create pods default

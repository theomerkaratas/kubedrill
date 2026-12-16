source /questions/_shared/learn.sh
can() { kubectl auth can-i "$@" --as=system:serviceaccount:rb07:bot; }
cannot() { ! can "$@"; }
check "bot can list pods in rb07" can list pods -n rb07
check "bot can not delete nodes" cannot delete nodes
check "bot can not read secrets in kube-system" cannot get secrets -n kube-system

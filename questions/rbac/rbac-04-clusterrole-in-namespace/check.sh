source /questions/_shared/learn.sh
can() { kubectl auth can-i "$@" --as=system:serviceaccount:rb04:bot; }
cannot() { ! can "$@"; }
check "bot can list pods in rb04" can list pods -n rb04
check "bot can not list pods in default" cannot list pods -n default

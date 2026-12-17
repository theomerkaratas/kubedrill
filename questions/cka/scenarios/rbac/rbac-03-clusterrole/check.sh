source /questions/_shared/learn.sh
can() { kubectl auth can-i "$@" --as=system:serviceaccount:rb03:bot; }
cannot() { ! can "$@"; }
check "bot can list nodes" can list nodes
check "bot can not delete nodes" cannot delete nodes

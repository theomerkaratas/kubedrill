source /questions/_shared/learn.sh
can() { kubectl auth can-i "$@" --as=system:serviceaccount:rb01:bot; }
cannot() { ! can "$@"; }
check "bot can list pods" can list pods -n rb01
check "bot can get pods" can get pods -n rb01
check "bot can not delete pods" cannot delete pods -n rb01

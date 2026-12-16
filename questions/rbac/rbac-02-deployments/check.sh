source /questions/_shared/learn.sh
can() { kubectl auth can-i "$@" --as=system:serviceaccount:rb02:bot; }
cannot() { ! can "$@"; }
check "bot can create deployments" can create deployments.apps -n rb02
check "bot can update deployments" can update deployments.apps -n rb02
check "bot can not delete deployments" cannot delete deployments.apps -n rb02

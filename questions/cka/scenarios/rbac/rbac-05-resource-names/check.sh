source /questions/_shared/learn.sh
can() { kubectl auth can-i "$@" --as=system:serviceaccount:rb05:bot; }
cannot() { ! can "$@"; }
check "bot can get feature-flags" can get configmap/feature-flags -n rb05
check "bot can not get payroll" cannot get configmap/payroll -n rb05

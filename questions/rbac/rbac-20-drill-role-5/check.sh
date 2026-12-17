source /questions/_shared/learn.sh
t1() { [ "$(kubectl auth can-i create jobs -n drrbc20 --as=system:serviceaccount:drrbc20:runner)" = yes ]; }
check "runner can create jobs" t1

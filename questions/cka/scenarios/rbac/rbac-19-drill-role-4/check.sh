source /questions/_shared/learn.sh
t1() { [ "$(kubectl auth can-i list services -n drrbc19 --as=system:serviceaccount:drrbc19:auditor)" = yes ]; }
check "auditor can list services" t1

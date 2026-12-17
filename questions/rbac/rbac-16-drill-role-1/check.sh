source /questions/_shared/learn.sh
t1() { [ "$(kubectl auth can-i list pods -n drrbc16 --as=system:serviceaccount:drrbc16:viewer)" = yes ]; }
check "viewer can get and list pods" t1

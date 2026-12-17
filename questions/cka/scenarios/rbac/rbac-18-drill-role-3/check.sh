source /questions/_shared/learn.sh
t1() { [ "$(kubectl auth can-i delete configmaps -n drrbc18 --as=system:serviceaccount:drrbc18:cleaner)" = yes ]; }
check "cleaner can delete configmaps" t1

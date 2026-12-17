source /questions/_shared/learn.sh
t1() { [ "$(kubectl auth can-i create deployments -n drrbc17 --as=system:serviceaccount:drrbc17:deployer)" = yes ]; }
check "deployer can create deployments" t1

source /questions/_shared/learn.sh
ok() { [ "$(kubectl get csr ct09-user -o jsonpath='{.status.conditions[?(@.type=="Denied")].status}')" = True ]; }
check "The request is denied" ok

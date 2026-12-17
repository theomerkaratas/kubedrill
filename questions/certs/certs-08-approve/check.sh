source /questions/_shared/learn.sh
ok() { [ "$(kubectl get csr ct08-user -o jsonpath='{.status.conditions[?(@.type=="Approved")].status}')" = True ]; }
check "The request is approved" ok

source /questions/_shared/learn.sh
u() { [ "$(kubectl get node cka-worker -o jsonpath='{.spec.unschedulable}')" = true ]; }
check "cka-worker is unschedulable" u
e() { [ -z "$(kubectl -n nd06 get pods --field-selector spec.nodeName=cka-worker -o name)" ]; }
check "The Pods of this scenario have left the node" e

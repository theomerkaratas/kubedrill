source /questions/_shared/learn.sh
o() { [ "$(kubectl get pod nd01-web-cka-control-plane -o jsonpath='{.metadata.ownerReferences[0].kind}')" = Node ]; }
check "Static Pod nd01-web is running from the node" o

source /questions/_shared/learn.sh
check "cka-worker has the taint" [ "$(kubectl get node cka-worker -o jsonpath='{.spec.taints[?(@.key=="kubedrill.io/team")].value}')" = ml ]
check "Pod trainer runs on cka-worker" is sc02 pod/trainer '{.spec.nodeName}' cka-worker

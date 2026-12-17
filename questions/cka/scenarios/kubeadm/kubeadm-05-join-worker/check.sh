ready() { [ "$(kubectl get node node01 -o jsonpath='{.status.conditions[?(@.type=="Ready")].status}' 2>/dev/null)" = True ]; }
check "node01 is part of the cluster" kubectl get node node01
check "node01 is Ready" ready
worker() { local out; out=$(kubectl get nodes -l '!node-role.kubernetes.io/control-plane' -o name) && grep -qx node/node01 <<<"$out"; }
check "node01 joined as a worker" worker

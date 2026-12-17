ready() { [ "$(kubectl get node node01 -o jsonpath='{.status.conditions[?(@.type=="Ready")].status}')" = True ]; }
labelled() { kubectl get nodes -l 'pool=batch' -o name | grep -qx node/node01; }
check "node01 is part of the cluster" kubectl get node node01
check "node01 is Ready" ready
check "node01 has label pool=batch" labelled

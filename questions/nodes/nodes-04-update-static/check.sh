source /questions/_shared/learn.sh
i() { [ "$(kubectl get pod nd04-tool-cka-control-plane -o jsonpath='{.spec.containers[0].image}')" = busybox:1.37 ]; }
check "The static Pod runs busybox:1.37" i

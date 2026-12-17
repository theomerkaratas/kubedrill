source /questions/_shared/learn.sh
check "logger is a native sidecar" is wl10 pod/orders '{.spec.initContainers[?(@.name=="logger")].restartPolicy}' Always
check "The Pod is Ready" kubectl -n wl10 wait --for=condition=Ready pod/orders --timeout=60s
logs() { [ -n "$(kubectl -n wl10 logs orders -c logger)" ]; }
check "The sidecar prints the app's log" logs

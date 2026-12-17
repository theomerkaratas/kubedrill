source /questions/_shared/learn.sh
f() { on "$CONTROLPLANE" 'test ! -e /etc/kubernetes/manifests/nd02-ghost.yaml'; }
check "The manifest is gone" f
g() { [ -z "$(kubectl get pod nd02-ghost-cka-control-plane --ignore-not-found -o name)" ]; }
check "The Pod is gone" g

source /questions/_shared/learn.sh
o() { on "$CONTROLPLANE" '[ "$(kubectl --kubeconfig /course/kc10/staging.conf config get-contexts -o name)" = staging ]'; }
check "staging.conf has exactly one context" o
w() { on "$CONTROLPLANE" 'kubectl --kubeconfig /course/kc10/staging.conf --request-timeout=10s get nodes'; }
check "staging.conf works" w

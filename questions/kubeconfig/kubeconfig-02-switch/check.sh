source /questions/_shared/learn.sh
t() { on "$CONTROLPLANE" '[ "$(kubectl --kubeconfig /course/kc02/config config current-context)" = staging ]'; }
check "The current context is staging" t

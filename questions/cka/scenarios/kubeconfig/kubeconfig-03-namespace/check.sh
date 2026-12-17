source /questions/_shared/learn.sh
t() { on "$CONTROLPLANE" '[ "$(kubectl --kubeconfig /course/kc03/config config view -o jsonpath="{.contexts[?(@.name==\"admin\")].context.namespace}")" = kc03 ]'; }
check "Context admin defaults to kc03" t

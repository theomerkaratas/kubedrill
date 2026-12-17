source /questions/_shared/learn.sh
u() { on "$CONTROLPLANE" '[ "$(kubectl --kubeconfig /course/kc06/config config view -o jsonpath="{.contexts[?(@.name==\"ci\")].context.user}")" = ci-bot ]'; }
check "Context ci uses ci-bot" u
n() { on "$CONTROLPLANE" '[ "$(kubectl --kubeconfig /course/kc06/config config view -o jsonpath="{.contexts[?(@.name==\"ci\")].context.namespace}")" = builds ]'; }
check "Context ci defaults to builds" n

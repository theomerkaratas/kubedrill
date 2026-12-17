source /questions/_shared/learn.sh
t() { on "$CONTROLPLANE" '[ "$(kubectl --kubeconfig /course/kc05/config config view --raw -o jsonpath="{.users[?(@.name==\"ci-bot\")].user.token}")" = practice-token-123 ]'; }
check "User ci-bot has the token" t

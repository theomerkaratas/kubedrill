source /questions/_shared/learn.sh
found() {
  local s; s=$(on "$CONTROLPLANE" 'cat /course/ka18/secret.txt' | tr -d '[:space:]') || return 1
  [ -n "$s" ] && [ "$(kubectl -n kube-system get secret "$s" -o jsonpath='{.data.description}' | base64 -d)" = learning ]
}
check "secret.txt names the Secret of your token with description learning" found

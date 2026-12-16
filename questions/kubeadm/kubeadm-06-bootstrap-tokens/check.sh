gone() { local out; out=$(kubectl -n kube-system get secrets -o name) && ! grep -q bootstrap-token-leak01 <<<"$out"; }
check "The leaked token is deleted" gone
id=$(on "$CONTROLPLANE" 'kubeadm token list 2>/dev/null' | grep -w ci-runner | head -n 1 | cut -d. -f1)
check "A token with description ci-runner exists" test -n "$id"
ttl() {
  local exp
  [ -n "$id" ] && exp=$(kubectl -n kube-system get secret "bootstrap-token-$id" -o jsonpath='{.data.expiration}' | base64 -d) && [ -n "$exp" ] &&
  on "$CONTROLPLANE" "left=\$(( \$(date -d '$exp' +%s) - \$(date +%s) )); [ \$left -gt 0 ] && [ \$left -le 7200 ]"
}
check "It expires within 2 hours" ttl
saved() { [ -n "$id" ] && on "$CONTROLPLANE" "grep -Eq 'kubeadm join .*--token $id\.[a-z0-9]{16}' /course/kubeadm-06/join.sh"; }
check "join.sh contains the join command for the new token" saved

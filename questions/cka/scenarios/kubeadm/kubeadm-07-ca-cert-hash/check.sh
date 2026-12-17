want=$(on "$CONTROLPLANE" 'openssl x509 -pubkey -in /etc/kubernetes/pki/ca.crt | openssl pkey -pubin -outform der | openssl dgst -sha256 -r | cut -d" " -f1')
check "hash.txt contains the hash of the CA certificate" on "$CONTROLPLANE" "[ -n '$want' ] && [ \"\$(tr -d '[:space:]' < /course/kubeadm-07/hash.txt)\" = 'sha256:$want' ]"
check "join.sh points at the API server" on "$CONTROLPLANE" "grep -q 'kubeadm join cka-control-plane:6443' /course/kubeadm-07/join.sh"
check "join.sh contains the CA hash" on "$CONTROLPLANE" "grep -Eq -- '--discovery-token-ca-cert-hash[ =]sha256:$want' /course/kubeadm-07/join.sh"
token() {
  local id
  id=$(on "$CONTROLPLANE" 'cat /course/kubeadm-07/join.sh' | grep -oE -- '--token[ =][a-z0-9]{6}\.[a-z0-9]{16}' | grep -oE '[a-z0-9]{6}\.' | tr -d .) &&
  [ -n "$id" ] && kubectl -n kube-system get secret "bootstrap-token-$id"
}
check "join.sh contains a token which exists in the cluster" token

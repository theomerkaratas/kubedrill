on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf
  for id in $(kubeadm token list 2>/dev/null | grep -E "ci-runner|pasted into a public chat" | cut -d. -f1); do kubeadm token delete "$id"; done
  kubeadm token create leak01.0123456789abcdef --ttl 0 --description "pasted into a public chat"
  rm -rf /course/kubeadm-06 && mkdir -p /course/kubeadm-06'

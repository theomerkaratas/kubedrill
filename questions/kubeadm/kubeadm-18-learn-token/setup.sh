source /questions/_shared/learn.sh
fresh_dir /course/ka18
for t in $(on "$CONTROLPLANE" "KUBECONFIG=/etc/kubernetes/admin.conf kubeadm token list 2>/dev/null | awk '/learning/ {print \$1}'"); do
  on "$CONTROLPLANE" "KUBECONFIG=/etc/kubernetes/admin.conf kubeadm token delete $t"
done

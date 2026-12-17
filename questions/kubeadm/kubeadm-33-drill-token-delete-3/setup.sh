source /questions/_shared/learn.sh
fresh_ns drkum33
fresh_dir /course/drkum33
kubectl -n kube-system delete secret bootstrap-token-leak03 --ignore-not-found
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drkum33
kubeadm token create leak03.0123456789abcdef --ttl 1h'

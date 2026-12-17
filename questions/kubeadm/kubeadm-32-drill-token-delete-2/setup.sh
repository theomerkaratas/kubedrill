source /questions/_shared/learn.sh
fresh_ns drkum32
fresh_dir /course/drkum32
kubectl -n kube-system delete secret bootstrap-token-leak02 --ignore-not-found
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drkum32
kubeadm token create leak02.0123456789abcdef --ttl 1h'

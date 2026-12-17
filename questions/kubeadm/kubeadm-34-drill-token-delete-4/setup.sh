source /questions/_shared/learn.sh
fresh_ns drkum34
fresh_dir /course/drkum34
kubectl -n kube-system delete secret bootstrap-token-leak04 --ignore-not-found
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drkum34
kubeadm token create leak04.0123456789abcdef --ttl 1h'

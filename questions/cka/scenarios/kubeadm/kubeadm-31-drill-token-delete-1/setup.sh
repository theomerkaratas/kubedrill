source /questions/_shared/learn.sh
fresh_ns drkum31
fresh_dir /course/drkum31
kubectl -n kube-system delete secret bootstrap-token-leak01 --ignore-not-found
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drkum31
kubeadm token create leak01.0123456789abcdef --ttl 1h'

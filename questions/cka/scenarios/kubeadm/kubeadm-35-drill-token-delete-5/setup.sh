source /questions/_shared/learn.sh
fresh_ns drkum35
fresh_dir /course/drkum35
kubectl -n kube-system delete secret bootstrap-token-leak05 --ignore-not-found
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drkum35
kubeadm token create leak05.0123456789abcdef --ttl 1h'

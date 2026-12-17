source /questions/_shared/learn.sh
fresh_ns drkug16
fresh_dir /course/drkug16
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drkug16
cp /etc/kubernetes/admin.conf /course/drkug16/config; kubectl --kubeconfig /course/drkug16/config config rename-context $(kubectl --kubeconfig /course/drkug16/config config current-context) admin'
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drkug16
kubectl --kubeconfig config config set-context prod-eu --namespace=default'

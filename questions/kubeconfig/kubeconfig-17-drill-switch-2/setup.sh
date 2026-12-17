source /questions/_shared/learn.sh
fresh_ns drkug17
fresh_dir /course/drkug17
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drkug17
cp /etc/kubernetes/admin.conf /course/drkug17/config; kubectl --kubeconfig /course/drkug17/config config rename-context $(kubectl --kubeconfig /course/drkug17/config config current-context) admin'
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drkug17
kubectl --kubeconfig config config set-context prod-us --namespace=default'

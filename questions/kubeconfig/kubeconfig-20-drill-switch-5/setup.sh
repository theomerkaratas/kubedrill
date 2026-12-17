source /questions/_shared/learn.sh
fresh_ns drkug20
fresh_dir /course/drkug20
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drkug20
cp /etc/kubernetes/admin.conf /course/drkug20/config; kubectl --kubeconfig /course/drkug20/config config rename-context $(kubectl --kubeconfig /course/drkug20/config config current-context) admin'
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drkug20
kubectl --kubeconfig config config set-context training --namespace=default'

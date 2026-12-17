source /questions/_shared/learn.sh
fresh_ns drkug19
fresh_dir /course/drkug19
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drkug19
cp /etc/kubernetes/admin.conf /course/drkug19/config; kubectl --kubeconfig /course/drkug19/config config rename-context $(kubectl --kubeconfig /course/drkug19/config config current-context) admin'
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drkug19
kubectl --kubeconfig config config set-context sandbox --namespace=default'

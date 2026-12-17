source /questions/_shared/learn.sh
fresh_ns drkug18
fresh_dir /course/drkug18
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drkug18
cp /etc/kubernetes/admin.conf /course/drkug18/config; kubectl --kubeconfig /course/drkug18/config config rename-context $(kubectl --kubeconfig /course/drkug18/config config current-context) admin'
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drkug18
kubectl --kubeconfig config config set-context staging --namespace=default'

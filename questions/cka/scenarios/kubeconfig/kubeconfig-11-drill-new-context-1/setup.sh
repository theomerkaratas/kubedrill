source /questions/_shared/learn.sh
fresh_ns drkug11
fresh_dir /course/drkug11
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drkug11
cp /etc/kubernetes/admin.conf /course/drkug11/config; kubectl --kubeconfig /course/drkug11/config config rename-context $(kubectl --kubeconfig /course/drkug11/config config current-context) admin'

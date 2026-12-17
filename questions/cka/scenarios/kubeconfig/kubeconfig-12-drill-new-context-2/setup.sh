source /questions/_shared/learn.sh
fresh_ns drkug12
fresh_dir /course/drkug12
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drkug12
cp /etc/kubernetes/admin.conf /course/drkug12/config; kubectl --kubeconfig /course/drkug12/config config rename-context $(kubectl --kubeconfig /course/drkug12/config config current-context) admin'

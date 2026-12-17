source /questions/_shared/learn.sh
fresh_ns drkug15
fresh_dir /course/drkug15
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drkug15
cp /etc/kubernetes/admin.conf /course/drkug15/config; kubectl --kubeconfig /course/drkug15/config config rename-context $(kubectl --kubeconfig /course/drkug15/config config current-context) admin'

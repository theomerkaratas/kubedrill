source /questions/_shared/learn.sh
fresh_ns drkug13
fresh_dir /course/drkug13
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drkug13
cp /etc/kubernetes/admin.conf /course/drkug13/config; kubectl --kubeconfig /course/drkug13/config config rename-context $(kubectl --kubeconfig /course/drkug13/config config current-context) admin'

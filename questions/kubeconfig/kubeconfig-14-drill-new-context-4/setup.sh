source /questions/_shared/learn.sh
fresh_ns drkug14
fresh_dir /course/drkug14
on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; set -e; cd /course/drkug14
cp /etc/kubernetes/admin.conf /course/drkug14/config; kubectl --kubeconfig /course/drkug14/config config rename-context $(kubectl --kubeconfig /course/drkug14/config config current-context) admin'

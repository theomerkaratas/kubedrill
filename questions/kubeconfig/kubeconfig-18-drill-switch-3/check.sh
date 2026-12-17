source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drkug18; [ "$(kubectl --kubeconfig config config current-context)" = staging ]'; }
check "Current context is staging" t1

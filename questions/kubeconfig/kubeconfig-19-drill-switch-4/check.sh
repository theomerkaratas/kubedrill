source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drkug19; [ "$(kubectl --kubeconfig config config current-context)" = sandbox ]'; }
check "Current context is sandbox" t1

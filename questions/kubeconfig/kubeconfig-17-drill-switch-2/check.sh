source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drkug17; [ "$(kubectl --kubeconfig config config current-context)" = prod-us ]'; }
check "Current context is prod-us" t1

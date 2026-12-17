source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drkug16; [ "$(kubectl --kubeconfig config config current-context)" = prod-eu ]'; }
check "Current context is prod-eu" t1

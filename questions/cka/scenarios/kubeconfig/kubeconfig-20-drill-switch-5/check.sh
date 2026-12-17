source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drkug20; [ "$(kubectl --kubeconfig config config current-context)" = training ]'; }
check "Current context is training" t1

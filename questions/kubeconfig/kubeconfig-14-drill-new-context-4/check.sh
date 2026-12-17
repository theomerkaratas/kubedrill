source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drkug14; kubectl --kubeconfig config config get-contexts data --no-headers | grep -qw analytics'; }
check "Context data defaults to analytics" t1

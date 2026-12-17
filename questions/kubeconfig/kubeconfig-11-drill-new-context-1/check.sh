source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drkug11; kubectl --kubeconfig config config get-contexts dev --no-headers | grep -qw development'; }
check "Context dev defaults to development" t1

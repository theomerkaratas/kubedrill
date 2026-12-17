source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drkug15; kubectl --kubeconfig config config get-contexts edge --no-headers | grep -qw gateways'; }
check "Context edge defaults to gateways" t1

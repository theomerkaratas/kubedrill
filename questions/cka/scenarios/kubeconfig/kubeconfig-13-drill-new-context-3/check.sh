source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drkug13; kubectl --kubeconfig config config get-contexts ops --no-headers | grep -qw monitoring'; }
check "Context ops defaults to monitoring" t1

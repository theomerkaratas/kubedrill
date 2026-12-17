source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drkug12; kubectl --kubeconfig config config get-contexts qa --no-headers | grep -qw testing'; }
check "Context qa defaults to testing" t1

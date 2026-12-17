source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drnot20; [ -s value.txt ] && [ "$(cat value.txt)" = "$(sysctl -n net.core.somaxconn)" ]'; }
check "value.txt has the value" t1

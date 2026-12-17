source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drnot17; [ -s value.txt ] && [ "$(cat value.txt)" = "$(sysctl -n net.ipv4.conf.all.rp_filter)" ]'; }
check "value.txt has the value" t1

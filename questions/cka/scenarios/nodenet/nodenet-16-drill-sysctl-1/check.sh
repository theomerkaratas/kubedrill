source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drnot16; [ -s value.txt ] && [ "$(cat value.txt)" = "$(sysctl -n net.ipv4.ip_forward)" ]'; }
check "value.txt has the value" t1

source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drnot19; [ -s value.txt ] && [ "$(cat value.txt)" = "$(sysctl -n net.ipv4.tcp_syncookies)" ]'; }
check "value.txt has the value" t1

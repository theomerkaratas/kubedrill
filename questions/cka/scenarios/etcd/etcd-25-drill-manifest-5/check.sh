source /questions/_shared/learn.sh
source /questions/_shared/etcd.sh
install_etcd_tools
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/dretd25; [ -s answer.txt ] && [ "$(cat answer.txt)" = "$(sed -n "s/^ *- --peer-trusted-ca-file=//p" /etc/kubernetes/manifests/etcd.yaml)" ]'; }
check "answer.txt has the value" t1

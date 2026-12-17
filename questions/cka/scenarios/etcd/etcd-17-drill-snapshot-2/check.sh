source /questions/_shared/learn.sh
source /questions/_shared/etcd.sh
install_etcd_tools
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/dretd17; etcdutl snapshot status before-upgrade.db'; }
check "before-upgrade.db is a valid snapshot" t1

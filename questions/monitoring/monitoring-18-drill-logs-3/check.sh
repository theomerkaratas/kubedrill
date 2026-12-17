source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drmog18; grep -q "index-rebuilt" indexer.log'; }
check "indexer.log has the log line" t1

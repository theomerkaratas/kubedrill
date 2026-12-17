source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drmog16; grep -q "imported-412-rows" importer.log'; }
check "importer.log has the log line" t1

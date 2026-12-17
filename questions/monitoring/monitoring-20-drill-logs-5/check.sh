source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drmog20; grep -q "removed-17-files" cleaner.log'; }
check "cleaner.log has the log line" t1

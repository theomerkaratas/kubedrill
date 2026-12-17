source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drmog19; grep -q "report-sent" reporter.log'; }
check "reporter.log has the log line" t1

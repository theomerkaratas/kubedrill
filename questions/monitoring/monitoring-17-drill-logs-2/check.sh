source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drmog17; grep -q "queue-is-empty" mailer.log'; }
check "mailer.log has the log line" t1

source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drapi18; grep -q "\"name\": \"teams\"" out.json && grep -q "platform" out.json'; }
check "out.json is ConfigMap teams" t1

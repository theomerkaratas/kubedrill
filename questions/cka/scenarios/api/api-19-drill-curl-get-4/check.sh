source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drapi19; grep -q "\"name\": \"fruits\"" out.json && grep -q "quince" out.json'; }
check "out.json is ConfigMap fruits" t1

source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drapi16; grep -q "\"name\": \"colors\"" out.json && grep -q "teal" out.json'; }
check "out.json is ConfigMap colors" t1

source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drapi17; grep -q "\"name\": \"cities\"" out.json && grep -q "izmir" out.json'; }
check "out.json is ConfigMap cities" t1

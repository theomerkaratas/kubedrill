source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; cd /course/drapi20; grep -q "\"name\": \"tools\"" out.json && grep -q "spanner" out.json'; }
check "out.json is ConfigMap tools" t1

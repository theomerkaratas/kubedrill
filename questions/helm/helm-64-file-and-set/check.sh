source /questions/_shared/learn.sh
check "Message comes from the file" is hz64 configmap/app-hello '{.data.message}' 'production'
check "Replicas come from --set" is hz64 deploy/app-hello '{.spec.replicas}' '2'
t() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; grep -q "replicas: 7" /course/hz64/prod.yaml'; }
check "prod.yaml was not edited" t

source /questions/_shared/learn.sh
check "Deployment test-web exists" is kz56 deploy/test-web '{.metadata.name}' 'test-web'
check "Service test-web exists" is kz56 service/test-web '{.metadata.name}' 'test-web'
t() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; ! grep -q namePrefix /course/kz56/app/kustomization.yaml'; }
check "The base was not edited" t

source /questions/_shared/learn.sh
check "Request is 64Mi" is kz57 deploy/web '{.spec.template.spec.containers[0].resources.requests.memory}' '64Mi'
check "Limit is 128Mi" is kz57 deploy/web '{.spec.template.spec.containers[0].resources.limits.memory}' '128Mi'
t() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; ! grep -q 128Mi /course/kz57/app/deployment.yaml'; }
check "deployment.yaml was not edited" t

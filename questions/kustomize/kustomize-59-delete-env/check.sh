source /questions/_shared/learn.sh
check "Only MODE is left" is kz59 deploy/web '{.spec.template.spec.containers[0].env[*].name}' 'MODE'
t() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; grep -q DEBUG /course/kz59/app/deployment.yaml'; }
check "deployment.yaml was not edited" t

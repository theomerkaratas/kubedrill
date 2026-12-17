source /questions/_shared/learn.sh
check "MODE is web" is kz60 deploy/web '{.spec.template.spec.containers[0].env[0].value}' 'web'
t() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; grep -q "^replacements:" /course/kz60/app/kustomization.yaml'; }
check "A replacement is used" t
t() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; grep -q normal /course/kz60/app/deployment.yaml'; }
check "deployment.yaml was not edited" t

source /questions/_shared/learn.sh
check "Image is httpd:2.4-alpine" is kz62 deploy/web '{.spec.template.spec.containers[0].image}' 'httpd:2.4-alpine'
t() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; grep -q nginx:1.27-alpine /course/kz62/app/deployment.yaml'; }
check "deployment.yaml was not edited" t

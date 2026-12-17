source /questions/_shared/learn.sh
check "Ports are 80 and 9113" is kz65 service/web '{.spec.ports[*].port}' '80 9113'
t() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; ! grep -q 9113 /course/kz65/app/service.yaml'; }
check "service.yaml was not edited" t

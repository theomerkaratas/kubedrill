source /questions/_shared/learn.sh
check "The Service listens on 8080" is hz62 service/app-hello '{.spec.ports[0].port}' '8080'
t() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; helm template x /course/hz62/chart -s templates/service.yaml | grep -Eq "port: 80$"'; }
check "The chart still defaults to 80" t

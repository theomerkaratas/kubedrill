source /questions/_shared/learn.sh
check "orders has 2 replicas" is kz64 deploy/orders '{.spec.replicas}' '2'
check "billing has 2 replicas" is kz64 deploy/billing '{.spec.replicas}' '2'
check "site has 1 replica" is kz64 deploy/site '{.spec.replicas}' '1'
t() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; grep -q labelSelector /course/kz64/app/kustomization.yaml'; }
check "A labelSelector is used" t

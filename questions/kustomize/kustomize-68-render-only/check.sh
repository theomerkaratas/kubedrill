source /questions/_shared/learn.sh
t() { on "$CONTROLPLANE" 'export KUBECONFIG=/etc/kubernetes/admin.conf; grep -q "kind: Deployment" /course/kz68/out.yaml && grep -q "kind: Service" /course/kz68/out.yaml && grep -q "namespace: kz68" /course/kz68/out.yaml'; }
check "out.yaml has the Deployment and the Service" t
none() { [ -z "$(kubectl -n kz68 get deploy,svc -o name)" ]; }
check "Nothing was applied" none

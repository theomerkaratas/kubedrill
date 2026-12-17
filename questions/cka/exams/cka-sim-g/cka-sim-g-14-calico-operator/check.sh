source /questions/_shared/exam.sh
run "Namespace tigera-operator exists" 'kubectl get namespace tigera-operator'
run "The CRD is installed" 'kubectl get crd installations.operator.tigera.io'
run "The Pod network is 10.213.0.0/16" '[ "$(kubectl get installations.operator.tigera.io default -o jsonpath="{.spec.calicoNetwork.ipPools[0].cidr}")" = 10.213.0.0/16 ]'

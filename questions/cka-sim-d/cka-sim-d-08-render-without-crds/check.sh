source /questions/_shared/exam.sh
run "The Deployment was rendered for d-gitops" 'grep -q "kind: Deployment" /course/sim-d/8/deployer.yaml && grep -q "namespace: d-gitops" /course/sim-d/8/deployer.yaml'
run "It has 3 replicas" 'grep -q "replicas: 3" /course/sim-d/8/deployer.yaml'
run "No CRD is in the output" '[ -s /course/sim-d/8/deployer.yaml ] && ! grep -q CustomResourceDefinition /course/sim-d/8/deployer.yaml'
run "Nothing was installed" '! kubectl -n d-gitops get deploy deployer 2>/dev/null'

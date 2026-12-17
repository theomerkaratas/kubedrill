source /questions/_shared/learn.sh
check "Deployment prod-web exists with 3 replicas" is k49 deployment/prod-web '{.spec.replicas}' 3
check "The prefix and the patch are still used" on "$CONTROLPLANE" 'd=/course/k49/overlays/prod; grep -q "namePrefix: prod-" $d/kustomization.yaml && grep -q "patch.yaml" $d/kustomization.yaml'

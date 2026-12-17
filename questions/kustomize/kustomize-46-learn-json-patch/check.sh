source /questions/_shared/learn.sh
check "It has 2 replicas" is k46 deployment/web '{.spec.replicas}' 2
check "The image is nginx:1.27-alpine" is k46 deployment/web '{.spec.template.spec.containers[0].image}' nginx:1.27-alpine
check "A JSON patch was used" on "$CONTROLPLANE" 'grep -q "op: replace" /course/k46/kustomization.yaml'
check "deployment.yaml was not edited" on "$CONTROLPLANE" 'grep -q nginx:1.25-alpine /course/k46/deployment.yaml'

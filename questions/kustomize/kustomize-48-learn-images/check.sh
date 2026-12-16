source /questions/_shared/learn.sh
check "The Deployment uses nginx:1.27-alpine" is k48 deployment/web '{.spec.template.spec.containers[0].image}' nginx:1.27-alpine
check "It was fixed in the images field" on "$CONTROLPLANE" 'grep -q "name: nginx" /course/k48/kustomization.yaml && grep -q nginx:1.25-alpine /course/k48/deployment.yaml'

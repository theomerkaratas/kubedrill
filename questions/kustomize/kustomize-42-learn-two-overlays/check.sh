source /questions/_shared/learn.sh
check "dev-web exists with 1 replica" is k42 deployment/dev-web '{.spec.replicas}' 1
check "prod-web exists with 3 replicas" is k42 deployment/prod-web '{.spec.replicas}' 3
check "The base was not edited" on "$CONTROLPLANE" 'grep -q "replicas: 1" /course/k42/base/deployment.yaml'
check "Both overlays exist" on "$CONTROLPLANE" 'test -f /course/k42/overlays/dev/kustomization.yaml -a -f /course/k42/overlays/prod/kustomization.yaml'

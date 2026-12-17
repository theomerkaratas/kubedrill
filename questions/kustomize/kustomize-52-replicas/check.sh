source /questions/_shared/learn.sh
check "Deployment has 3 replicas" is kx52 deployment/web '{.spec.replicas}' '3'
same() { on "$CONTROLPLANE" 'grep -q "replicas: 1" /course/kx52/app/deployment.yaml'; }
check "deployment.yaml was not edited" same

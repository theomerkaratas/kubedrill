source /questions/_shared/learn.sh
check "Deployment shop has 3 ready replicas" is wl01 deployment/shop '{.status.readyReplicas}' 3
check "It uses nginx:1.27-alpine" is wl01 deployment/shop '{.spec.template.spec.containers[0].image}' nginx:1.27-alpine

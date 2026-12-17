source /questions/_shared/learn.sh
check "web-dev has 1 replica" is kz63 deploy/web-dev '{.spec.replicas}' '1'
check "web-staging has 3 replicas" is kz63 deploy/web-staging '{.spec.replicas}' '3'

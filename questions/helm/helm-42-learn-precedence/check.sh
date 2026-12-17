source /questions/_shared/learn.sh
check "Release order is installed" deployed h42 order
check "It runs 3 replicas (prod.yaml won)" is h42 deployment/order-hello '{.spec.replicas}' 3
check "The message is from-team (it survived the merge)" is h42 configmap/order-hello '{.data.message}' from-team

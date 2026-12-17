source /questions/_shared/learn.sh
check "api has 3 replicas" is drhem72 deploy/api-hello '{.spec.replicas}' '3'

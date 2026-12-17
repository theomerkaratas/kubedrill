source /questions/_shared/learn.sh
check "web has 2 replicas" is drhem71 deploy/web-hello '{.spec.replicas}' '2'

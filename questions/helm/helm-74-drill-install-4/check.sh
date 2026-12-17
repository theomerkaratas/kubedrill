source /questions/_shared/learn.sh
check "docs has 2 replicas" is drhem74 deploy/docs-hello '{.spec.replicas}' '2'

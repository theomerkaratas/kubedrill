source /questions/_shared/learn.sh
check "blog has 3 replicas" is drhem75 deploy/blog-hello '{.spec.replicas}' '3'

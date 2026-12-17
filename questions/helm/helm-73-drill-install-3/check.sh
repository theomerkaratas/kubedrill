source /questions/_shared/learn.sh
check "shop has 4 replicas" is drhem73 deploy/shop-hello '{.spec.replicas}' '4'

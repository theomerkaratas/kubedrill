source /questions/_shared/learn.sh
check "The message is sale" is h47 configmap/shop-hello '{.data.message}' sale
check "It still runs 3 replicas" is h47 deployment/shop-hello '{.spec.replicas}' 3

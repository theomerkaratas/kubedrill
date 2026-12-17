source /questions/_shared/exam.sh
eq "3 replicas" helm-104 deploy/shop-hello '{.spec.replicas}' 3
eq "The message is kept" helm-104 configmap/shop-hello '{.data.message}' summer-sale

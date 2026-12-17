source /questions/_shared/exam.sh
eq "2 replicas" hx-shop deployment/storefront-hello '{.spec.replicas}' 2
eq "Message comes from the file" hx-shop configmap/storefront-hello '{.data.message}' shop-production

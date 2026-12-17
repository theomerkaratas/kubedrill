source /questions/_shared/exam.sh
fresh_ns f-shop
kubectl -n f-shop create deployment shop-web --image=nginx:1.27-alpine

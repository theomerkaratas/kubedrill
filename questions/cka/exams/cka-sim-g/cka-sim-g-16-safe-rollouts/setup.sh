source /questions/_shared/exam.sh
fresh_ns g-cart
kubectl -n g-cart create deployment cart --image=nginx:1.27-alpine --replicas=4

source /questions/_shared/exam.sh
fresh_ns h-checkout
kubectl -n h-checkout create deployment checkout-web --image=nginx:1.27-alpine --replicas=3
kubectl -n h-checkout set resources deployment checkout-web --requests=cpu=20m

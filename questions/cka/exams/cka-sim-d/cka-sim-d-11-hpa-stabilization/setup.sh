source /questions/_shared/exam.sh
fresh_ns d-web
kubectl -n d-web create deployment storefront --image=nginx:1.27-alpine --replicas=2
kubectl -n d-web set resources deployment storefront --requests=cpu=50m

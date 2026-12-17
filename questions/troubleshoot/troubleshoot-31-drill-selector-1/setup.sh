source /questions/_shared/learn.sh
fresh_ns drtrt31
fresh_dir /course/drtrt31
kubectl -n drtrt31 create deployment orders --image=nginx:1.27-alpine
kubectl -n drtrt31 expose deployment orders --port=80
kubectl -n drtrt31 patch service orders -p '{"spec":{"selector":{"app":"order"}}}'

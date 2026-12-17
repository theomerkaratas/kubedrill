source /questions/_shared/learn.sh
fresh_ns drtrt33
fresh_dir /course/drtrt33
kubectl -n drtrt33 create deployment catalog --image=nginx:1.27-alpine
kubectl -n drtrt33 expose deployment catalog --port=80
kubectl -n drtrt33 patch service catalog -p '{"spec":{"selector":{"app":"catalogue"}}}'

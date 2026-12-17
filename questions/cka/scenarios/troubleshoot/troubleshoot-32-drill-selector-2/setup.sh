source /questions/_shared/learn.sh
fresh_ns drtrt32
fresh_dir /course/drtrt32
kubectl -n drtrt32 create deployment billing --image=nginx:1.27-alpine
kubectl -n drtrt32 expose deployment billing --port=80
kubectl -n drtrt32 patch service billing -p '{"spec":{"selector":{"app":"biling"}}}'

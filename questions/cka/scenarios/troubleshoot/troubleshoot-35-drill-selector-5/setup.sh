source /questions/_shared/learn.sh
fresh_ns drtrt35
fresh_dir /course/drtrt35
kubectl -n drtrt35 create deployment search --image=nginx:1.27-alpine
kubectl -n drtrt35 expose deployment search --port=80
kubectl -n drtrt35 patch service search -p '{"spec":{"selector":{"app":"serach"}}}'

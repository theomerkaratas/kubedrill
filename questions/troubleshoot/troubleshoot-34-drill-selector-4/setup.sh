source /questions/_shared/learn.sh
fresh_ns drtrt34
fresh_dir /course/drtrt34
kubectl -n drtrt34 create deployment users --image=nginx:1.27-alpine
kubectl -n drtrt34 expose deployment users --port=80
kubectl -n drtrt34 patch service users -p '{"spec":{"selector":{"app":"user-api"}}}'

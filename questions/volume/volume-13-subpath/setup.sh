source /questions/_shared/learn.sh
fresh_ns vo13
fresh_dir /course/vo13
kubectl -n vo13 create configmap settings --from-literal=app.conf=port=80

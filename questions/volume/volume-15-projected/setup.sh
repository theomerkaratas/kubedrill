source /questions/_shared/learn.sh
fresh_ns vo15
fresh_dir /course/vo15
kubectl -n vo15 create configmap public --from-literal=a=1
kubectl -n vo15 create secret generic private --from-literal=b=2

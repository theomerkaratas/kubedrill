source /questions/_shared/learn.sh
fresh_ns ig05
fresh_dir /course/ig05
kubectl delete ingressclass kubedrill-internal --ignore-not-found

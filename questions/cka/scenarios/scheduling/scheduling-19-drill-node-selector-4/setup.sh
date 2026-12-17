source /questions/_shared/learn.sh
fresh_ns drscg19
fresh_dir /course/drscg19
kubectl label node cka-worker kubedrill.io/cpu=fast --overwrite

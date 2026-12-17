source /questions/_shared/learn.sh
fresh_ns drscg17
fresh_dir /course/drscg17
kubectl label node cka-worker kubedrill.io/zone=west --overwrite

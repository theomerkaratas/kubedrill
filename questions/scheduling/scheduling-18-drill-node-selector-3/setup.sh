source /questions/_shared/learn.sh
fresh_ns drscg18
fresh_dir /course/drscg18
kubectl label node cka-worker kubedrill.io/team=search --overwrite

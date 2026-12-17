source /questions/_shared/learn.sh
fresh_ns drscg16
fresh_dir /course/drscg16
kubectl label node cka-worker kubedrill.io/disk=nvme --overwrite

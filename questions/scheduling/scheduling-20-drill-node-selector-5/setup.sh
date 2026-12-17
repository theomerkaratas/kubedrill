source /questions/_shared/learn.sh
fresh_ns drscg20
fresh_dir /course/drscg20
kubectl label node cka-worker kubedrill.io/env=lab --overwrite

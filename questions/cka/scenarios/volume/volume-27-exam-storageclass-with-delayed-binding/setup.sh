source /questions/_shared/exam.sh
fresh_dir /course/volume-27
node_sh <<'KUBEDRILL_SETUP'
kubectl delete storageclass vx-fast --ignore-not-found
KUBEDRILL_SETUP

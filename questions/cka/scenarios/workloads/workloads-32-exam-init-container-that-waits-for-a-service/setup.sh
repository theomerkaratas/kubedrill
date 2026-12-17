source /questions/_shared/exam.sh
fresh_ns wx-shop
fresh_dir /course/workloads-32
node_sh <<'KUBEDRILL_SETUP'
kubectl -n wx-shop create deploy shop --image=nginx:1.27-alpine
KUBEDRILL_SETUP

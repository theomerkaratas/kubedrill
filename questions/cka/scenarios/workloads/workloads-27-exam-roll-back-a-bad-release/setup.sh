source /questions/_shared/exam.sh
fresh_ns wx-cart
fresh_dir /course/workloads-27
node_sh <<'KUBEDRILL_SETUP'
kubectl -n wx-cart create deploy cart --image=nginx:1.27-alpine
kubectl -n wx-cart rollout status deploy cart --timeout=180s
kubectl -n wx-cart set image deploy cart nginx=nginx:9.99-nope
KUBEDRILL_SETUP

source /questions/_shared/exam.sh
fresh_ns wx-api
fresh_dir /course/workloads-31
node_sh <<'KUBEDRILL_SETUP'
kubectl -n wx-api create deploy api --image=nginx:1.27-alpine
kubectl -n wx-api rollout status deploy api --timeout=180s
KUBEDRILL_SETUP

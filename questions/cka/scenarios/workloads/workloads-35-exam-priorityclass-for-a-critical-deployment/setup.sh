source /questions/_shared/exam.sh
fresh_ns wx-pay
fresh_dir /course/workloads-35
node_sh <<'KUBEDRILL_SETUP'
kubectl delete priorityclass wx-payments wx-platform --ignore-not-found
kubectl create priorityclass wx-platform --value=743000
kubectl -n wx-pay create deploy payments --image=nginx:1.27-alpine
KUBEDRILL_SETUP

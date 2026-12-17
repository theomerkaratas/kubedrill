source /questions/_shared/exam.sh
fresh_ns nx-keep
fresh_dir /course/nodes-24
node_sh <<'KUBEDRILL_SETUP'
kubectl -n nx-keep run stays --image=nginx:1.27-alpine
kubectl -n nx-keep wait --for=condition=Ready pod/stays --timeout=180s
KUBEDRILL_SETUP

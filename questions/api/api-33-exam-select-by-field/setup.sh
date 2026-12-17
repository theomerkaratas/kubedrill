source /questions/_shared/exam.sh
fresh_ns px-phase
fresh_dir /course/api-33
node_sh <<'KUBEDRILL_SETUP'
kubectl -n px-phase run web --image=nginx:1.27-alpine
kubectl -n px-phase run migrate --image=busybox:1.36 --restart=Never -- true
kubectl -n px-phase wait --for=condition=Ready pod/web --timeout=180s
kubectl -n px-phase wait --for=jsonpath='{.status.phase}'=Succeeded pod/migrate --timeout=180s
KUBEDRILL_SETUP

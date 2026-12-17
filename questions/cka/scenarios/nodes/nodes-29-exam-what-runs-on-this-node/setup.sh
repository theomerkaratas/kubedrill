source /questions/_shared/exam.sh
fresh_ns nx-inv
fresh_dir /course/nodes-29
node_sh <<'KUBEDRILL_SETUP'
kubectl -n nx-inv run on-worker --image=nginx:1.27-alpine --overrides='{"spec":{"nodeName":"cka-worker"}}'
kubectl -n nx-inv run on-cp --image=nginx:1.27-alpine --overrides='{"spec":{"nodeName":"cka-control-plane"}}'
KUBEDRILL_SETUP

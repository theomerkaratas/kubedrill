source /questions/_shared/exam.sh
fresh_ns kd-maint
fresh_dir /course/kubeadm-42
node_sh <<'KUBEDRILL_SETUP'
kubectl -n kd-maint create deploy queue --image=nginx:1.27-alpine --replicas=2
kubectl -n kd-maint rollout status deploy queue --timeout=180s
KUBEDRILL_SETUP

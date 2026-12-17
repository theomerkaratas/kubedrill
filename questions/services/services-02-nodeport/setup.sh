source /questions/_shared/learn.sh
fresh_ns sv02
fresh_dir /course/sv02
kubectl -n sv02 create deployment web --image=nginx:1.27-alpine --replicas=2
kubectl -n sv02 rollout status deploy/web --timeout=180s

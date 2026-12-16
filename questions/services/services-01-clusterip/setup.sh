source /questions/_shared/learn.sh
fresh_ns sv01
fresh_dir /course/sv01
kubectl -n sv01 create deployment web --image=nginx:1.27-alpine --replicas=2
kubectl -n sv01 rollout status deploy/web --timeout=180s

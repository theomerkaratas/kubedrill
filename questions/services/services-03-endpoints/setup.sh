source /questions/_shared/learn.sh
fresh_ns sv03
fresh_dir /course/sv03
kubectl -n sv03 create deployment web --image=nginx:1.27-alpine --replicas=3
kubectl -n sv03 rollout status deploy/web --timeout=180s
kubectl -n sv03 expose deploy web --port=80

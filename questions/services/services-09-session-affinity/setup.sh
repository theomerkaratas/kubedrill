source /questions/_shared/learn.sh
fresh_ns sv09
fresh_dir /course/sv09
kubectl -n sv09 create deployment web --image=nginx:1.27-alpine --replicas=2
kubectl -n sv09 rollout status deploy/web --timeout=180s
kubectl -n sv09 expose deploy web --port=80

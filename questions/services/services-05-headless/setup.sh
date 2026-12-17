source /questions/_shared/learn.sh
fresh_ns sv05
fresh_dir /course/sv05
kubectl -n sv05 create deployment web --image=nginx:1.27-alpine --replicas=2
kubectl -n sv05 rollout status deploy/web --timeout=180s
kubectl -n sv05 run client --image=busybox:1.36 -- sleep 1d
kubectl -n sv05 wait --for=condition=Ready pod/client --timeout=180s

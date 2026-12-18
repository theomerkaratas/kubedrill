source /questions/_shared/exam.sh
fresh_ns ckad-expose-service
fresh_dir /course/ckad/expose-service
kubectl -n ckad-expose-service create deployment api --image=nginx:1.27-alpine --replicas=2
kubectl -n ckad-expose-service run client --image=busybox:1.36 --command -- sleep 3600
kubectl -n ckad-expose-service rollout status deployment/api --timeout=180s
kubectl -n ckad-expose-service wait --for=condition=Ready pod/client --timeout=180s

source /questions/_shared/exam.sh
fresh_ns ckad-nodeport
fresh_dir /course/ckad/nodeport
kubectl -n ckad-nodeport create deployment site --image=nginx:1.27-alpine --replicas=2
kubectl -n ckad-nodeport run client --image=busybox:1.36 --command -- sleep 3600
kubectl -n ckad-nodeport rollout status deployment/site --timeout=180s
kubectl -n ckad-nodeport wait --for=condition=Ready pod/client --timeout=180s

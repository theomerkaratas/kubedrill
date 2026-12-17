source /questions/_shared/exam.sh
fresh_ns monitoring-42
fresh_dir /course/monitoring/42
kubectl -n monitoring-42 run hello --image=nginx:1.27-alpine
kubectl -n monitoring-42 wait --for=condition=Ready pod/hello --timeout=180s

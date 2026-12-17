source /questions/_shared/exam.sh
fresh_ns monitoring-45
fresh_dir /course/monitoring/45
kubectl -n monitoring-45 run old --image=nginx:1.25-alpine
kubectl -n monitoring-45 run new --image=nginx:1.27-alpine

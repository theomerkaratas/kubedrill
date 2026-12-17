source /questions/_shared/exam.sh
fresh_ns monitoring-41
fresh_dir /course/monitoring/41
kubectl -n monitoring-41 run migrate --image=busybox:1.36 --restart=Never --command -- sh -c 'exit 42'
kubectl -n monitoring-41 wait --for=jsonpath='{.status.phase}'=Failed pod/migrate --timeout=180s

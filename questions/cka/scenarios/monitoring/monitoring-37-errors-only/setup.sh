source /questions/_shared/exam.sh
fresh_ns monitoring-37
fresh_dir /course/monitoring/37
kubectl -n monitoring-37 run svc --image=busybox:1.36 --command -- sh -c 'echo INFO boot; echo ERROR disk quota; echo INFO ready; echo ERROR cache miss; sleep infinity'
kubectl -n monitoring-37 wait --for=condition=Ready pod/svc --timeout=180s

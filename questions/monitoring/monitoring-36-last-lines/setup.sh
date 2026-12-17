source /questions/_shared/exam.sh
fresh_ns monitoring-36
fresh_dir /course/monitoring/36
kubectl -n monitoring-36 run counter --image=busybox:1.36 --command -- sh -c 'for i in $(seq 1 200); do echo "line $i"; done; sleep infinity'
kubectl -n monitoring-36 wait --for=condition=Ready pod/counter --timeout=180s

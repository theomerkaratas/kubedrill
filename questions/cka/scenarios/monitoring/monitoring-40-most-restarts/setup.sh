source /questions/_shared/exam.sh
fresh_ns monitoring-40
fresh_dir /course/monitoring/40
kubectl -n monitoring-40 run calm --image=nginx:1.27-alpine
kubectl -n monitoring-40 run jumpy --image=busybox:1.36 --command -- sh -c 'exit 1'
kubectl -n monitoring-40 wait --for=condition=Ready pod/calm --timeout=180s
for i in $(seq 40); do c=$(kubectl -n monitoring-40 get pod jumpy -o jsonpath='{.status.containerStatuses[0].restartCount}'); [ "${c:-0}" -ge 1 ] && break; sleep 3; done

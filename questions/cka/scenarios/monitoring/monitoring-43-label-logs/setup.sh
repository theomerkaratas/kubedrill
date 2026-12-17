source /questions/_shared/exam.sh
fresh_ns monitoring-43
fresh_dir /course/monitoring/43
for p in north south; do kubectl -n monitoring-43 run $p --image=busybox:1.36 --labels=app=ring --command -- sh -c "echo hello from $p; sleep infinity"; done
kubectl -n monitoring-43 wait --for=condition=Ready pod -l app=ring --timeout=180s

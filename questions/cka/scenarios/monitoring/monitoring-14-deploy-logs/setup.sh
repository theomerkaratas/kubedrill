source /questions/_shared/learn.sh
fresh_ns mo14
fresh_dir /course/mo14
kubectl -n mo14 create deployment worker --image=busybox:1.36 -- sh -c 'echo listening on queue invoices; sleep 1d'
kubectl -n mo14 rollout status deploy/worker --timeout=180s
sleep 3

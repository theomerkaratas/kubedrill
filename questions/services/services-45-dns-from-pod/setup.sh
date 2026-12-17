source /questions/_shared/exam.sh
fresh_ns services-45
fresh_dir /course/services/45
kubectl -n services-45 create service clusterip target --tcp=80:80
kubectl -n services-45 run dig --image=busybox:1.28 --command -- sleep infinity
kubectl -n services-45 wait --for=condition=Ready pod/dig --timeout=180s

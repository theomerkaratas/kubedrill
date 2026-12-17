source /questions/_shared/learn.sh
check "The Service is headless" is wl15 service/db '{.spec.clusterIP}' 'None'
check "Both replicas are ready" is wl15 statefulset/db '{.status.readyReplicas}' '2'
check "Pod db-1 exists" kubectl -n wl15 get pod db-1

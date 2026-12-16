source /questions/_shared/volumes.sh
check "StatefulSet queue has 2 replicas" is vol-queue statefulset/queue '{.spec.replicas}' 2
check "StatefulSet queue has a claim template named data" is vol-queue statefulset/queue '{.spec.volumeClaimTemplates[0].metadata.name}' data
check "The volume is mounted at /var/lib/queue" is vol-queue statefulset/queue '{.spec.template.spec.containers[0].volumeMounts[0].mountPath}' /var/lib/queue
check "Both replicas are running" rolled_out vol-queue statefulset/queue
check "PVC data-queue-0 is Bound" bound vol-queue data-queue-0
check "PVC data-queue-1 is Bound" bound vol-queue data-queue-1

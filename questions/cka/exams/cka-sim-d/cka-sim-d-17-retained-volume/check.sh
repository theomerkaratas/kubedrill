source /questions/_shared/exam.sh
eq "The claim is bound" d-data pvc/orders-data '{.status.phase}' Bound
eq "It is bound to d-orders-pv" d-data pvc/orders-data '{.spec.volumeName}' d-orders-pv
eq "The claim is mounted at /var/lib/orders" d-data deploy/orders-db '{.spec.template.spec.containers[0].volumeMounts[0].mountPath}' /var/lib/orders
up "Deployment orders-db is running" d-data deploy/orders-db

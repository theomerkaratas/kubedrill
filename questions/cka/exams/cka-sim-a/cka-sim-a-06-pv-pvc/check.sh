source /questions/_shared/learn.sh
pv() { [ "$(kubectl get pv atlas-data-pv -o jsonpath='{.spec.capacity.storage} {.spec.accessModes[0]} {.spec.hostPath.path} {.spec.storageClassName}')" = '3Gi ReadWriteOnce /srv/atlas atlas-local' ]; }
check "PV atlas-data-pv has the requested spec" pv
check "PVC atlas-data-pvc is bound to atlas-data-pv" is project-atlas-db pvc/atlas-data-pvc '{.spec.volumeName}' 'atlas-data-pv'
check "Deployment uses image nginx:1-alpine" is project-atlas-db deployment/atlas-data '{.spec.template.spec.containers[0].image}' 'nginx:1-alpine'
check "The volume is mounted at /var/atlas" is project-atlas-db deployment/atlas-data '{.spec.template.spec.containers[0].volumeMounts[0].mountPath}' '/var/atlas'
check "The Deployment is available" kubectl -n project-atlas-db rollout status deploy/atlas-data --timeout=45s

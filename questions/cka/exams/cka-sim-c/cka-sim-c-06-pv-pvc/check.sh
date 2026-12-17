source /questions/_shared/learn.sh
pv() { [ "$(kubectl get pv uploads-pv -o jsonpath='{.spec.capacity.storage} {.spec.accessModes[0]} {.spec.hostPath.path} {.spec.storageClassName}')" = '512Mi ReadWriteOnce /data/uploads uploads-local' ]; }
check "PV uploads-pv has the requested spec" pv
check "PVC uploads-pvc is bound to uploads-pv" is project-echo-db pvc/uploads-pvc '{.spec.volumeName}' 'uploads-pv'
check "Deployment uses image nginx:1-alpine" is project-echo-db deployment/uploads '{.spec.template.spec.containers[0].image}' 'nginx:1-alpine'
check "The volume is mounted at /srv/uploads" is project-echo-db deployment/uploads '{.spec.template.spec.containers[0].volumeMounts[0].mountPath}' '/srv/uploads'
check "The Deployment is available" kubectl -n project-echo-db rollout status deploy/uploads --timeout=45s

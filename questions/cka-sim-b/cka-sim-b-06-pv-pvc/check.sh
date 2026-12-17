source /questions/_shared/learn.sh
pv() { [ "$(kubectl get pv reports-pv -o jsonpath='{.spec.capacity.storage} {.spec.accessModes[0]} {.spec.hostPath.path} {.spec.storageClassName}')" = '1Gi ReadWriteOnce /opt/reports reports-local' ]; }
check "PV reports-pv has the requested spec" pv
check "PVC reports-pvc is bound to reports-pv" is project-nova-db pvc/reports-pvc '{.spec.volumeName}' 'reports-pv'
check "Deployment uses image httpd:2-alpine" is project-nova-db deployment/reports '{.spec.template.spec.containers[0].image}' 'httpd:2-alpine'
check "The volume is mounted at /usr/share/reports" is project-nova-db deployment/reports '{.spec.template.spec.containers[0].volumeMounts[0].mountPath}' '/usr/share/reports'
check "The Deployment is available" kubectl -n project-nova-db rollout status deploy/reports --timeout=45s

source /questions/_shared/volumes.sh
check "PVC mysql is Bound" bound vol-db mysql
check "PVC mysql is bound to the volume with the MySQL data" is vol-db pvc/mysql '{.spec.volumeName}' db-pv-2
check "Deployment mysql uses the claim mysql" is vol-db deployment/mysql '{.spec.template.spec.volumes[0].persistentVolumeClaim.claimName}' mysql
check "Deployment mysql is running" rolled_out vol-db deployment/mysql

source /questions/_shared/volumes.sh
check "PV web-pv has a capacity of 1Gi" is default pv/web-pv '{.spec.capacity.storage}' 1Gi
check "PV web-pv has access mode ReadWriteOnce" is default pv/web-pv '{.spec.accessModes[0]}' ReadWriteOnce
check "PV web-pv uses hostPath /opt/web-data" is default pv/web-pv '{.spec.hostPath.path}' /opt/web-data
check "PV web-pv has storageClassName manual" is default pv/web-pv '{.spec.storageClassName}' manual
check "PVC web-pvc is Bound" bound vol-store web-pvc
check "PVC web-pvc is bound to web-pv" is vol-store pvc/web-pvc '{.spec.volumeName}' web-pv

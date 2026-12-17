source /questions/_shared/volumes.sh
check "PV billing-pv still has 1Gi" is default pv/billing-pv '{.spec.capacity.storage}' 1Gi
check "PV billing-pv is still ReadWriteOnce only" is default pv/billing-pv '{.spec.accessModes[*]}' ReadWriteOnce
check "PVC billing-pvc is Bound" bound vol-billing billing-pvc
check "PVC billing-pvc is bound to billing-pv" is vol-billing pvc/billing-pvc '{.spec.volumeName}' billing-pv
check "Pod billing is running" ready vol-billing billing

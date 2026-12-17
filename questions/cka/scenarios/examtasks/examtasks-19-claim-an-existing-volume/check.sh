source /questions/_shared/constraint.sh
soon "archive-data is Bound to archive-pv" '[ "$(kubectl -n archive get pvc archive-data -o jsonpath="{.status.phase} {.spec.volumeName}")" = "Bound archive-pv" ]'
frozen "PersistentVolume archive-pv was not touched" t19 pv/archive-pv default '{.metadata.uid} {.spec.capacity} {.spec.accessModes} {.spec.storageClassName} {.spec.hostPath}'

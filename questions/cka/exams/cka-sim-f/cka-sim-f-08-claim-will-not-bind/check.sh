source /questions/_shared/exam.sh
soon "media-pvc is bound to f-media-pv" '[ "$(kubectl -n f-media get pvc media-pvc -o jsonpath="{.status.phase} {.spec.volumeName}")" = "Bound f-media-pv" ]'
eq "The volume still has 300Mi" default pv/f-media-pv '{.spec.capacity.storage}' 300Mi
eq "The volume is still ReadWriteOnce" default pv/f-media-pv '{.spec.accessModes[*]}' ReadWriteOnce

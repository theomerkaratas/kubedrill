source /questions/_shared/exam.sh
eq "The volume is unchanged" default pv/k-amber-pv '{.spec.capacity.storage}' 100Mi
soon "amber-claim is bound to k-amber-pv" '[ "$(kubectl -n k-amber get pvc amber-claim -o jsonpath="{.status.phase} {.spec.volumeName}")" = "Bound k-amber-pv" ]'

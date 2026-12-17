source /questions/_shared/exam.sh
soon "The claim is bound to vx-archive-pv" '[ "$(kubectl -n vx-archive get pvc archive -o jsonpath="{.status.phase} {.spec.volumeName}")" = "Bound vx-archive-pv" ]'

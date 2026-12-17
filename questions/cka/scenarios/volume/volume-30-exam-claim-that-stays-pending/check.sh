source /questions/_shared/exam.sh
soon "vx-wiki is bound to vx-wiki-pv" '[ "$(kubectl -n default get pvc vx-wiki -o jsonpath="{.status.phase} {.spec.volumeName}")" = "Bound vx-wiki-pv" ]'

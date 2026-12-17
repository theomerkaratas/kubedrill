source /questions/_shared/exam.sh
soon "data-kv-0 is bound" '[ "$(kubectl -n vx-kv get pvc data-kv-0 -o jsonpath={.status.phase})" = Bound ]'
soon "data-kv-1 is bound" '[ "$(kubectl -n vx-kv get pvc data-kv-1 -o jsonpath={.status.phase})" = Bound ]'

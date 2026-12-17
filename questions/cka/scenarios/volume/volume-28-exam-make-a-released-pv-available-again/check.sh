source /questions/_shared/exam.sh
soon "vx-reuse is Available" '[ "$(kubectl get pv vx-reuse -o jsonpath={.status.phase})" = Available ]'

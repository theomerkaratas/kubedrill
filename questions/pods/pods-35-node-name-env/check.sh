source /questions/_shared/exam.sh
soon "NODE is the node name" '[ "$(kubectl -n pods-35 exec where -- printenv NODE)" = "$(kubectl -n pods-35 get pod where -o jsonpath="{.spec.nodeName}")" ]'

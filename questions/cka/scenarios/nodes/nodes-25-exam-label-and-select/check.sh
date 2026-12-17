source /questions/_shared/exam.sh
run "The node is labelled" '[ "$(kubectl get node cka-worker -o jsonpath="{.metadata.labels.kubedrill\.io/rack}")" = b12 ]'
eq "The Pod selects it" nx-zone pod/probe '{.spec.nodeSelector.kubedrill\.io/rack}' b12

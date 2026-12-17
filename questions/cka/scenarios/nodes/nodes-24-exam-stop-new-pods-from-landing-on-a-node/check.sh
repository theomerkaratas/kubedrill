source /questions/_shared/exam.sh
run "cka-worker is unschedulable" '[ "$(kubectl get node cka-worker -o jsonpath={.spec.unschedulable})" = true ]'
eq "The existing Pod still runs" nx-keep pod/stays '{.status.phase}' Running

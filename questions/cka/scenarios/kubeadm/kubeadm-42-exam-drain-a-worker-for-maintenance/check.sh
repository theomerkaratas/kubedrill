source /questions/_shared/exam.sh
run "cka-worker is unschedulable" '[ "$(kubectl get node cka-worker -o jsonpath={.spec.unschedulable})" = true ]'
soon "No kd-maint Pod runs on cka-worker" '[ -z "$(kubectl -n kd-maint get pods --field-selector spec.nodeName=cka-worker -o name)" ]'

source /questions/_shared/constraint.sh
eq "settlement has value 74999" default priorityclass/settlement '{.value}' 74999
run "settlement is not the default" '[ "$(kubectl get priorityclass settlement -o jsonpath="{.globalDefault}")" != true ]'
eq "settler uses it" hard-priority deploy/settler '{.spec.template.spec.priorityClassName}' settlement
up "settler is running" hard-priority deploy/settler
soon "The running Pods have priority 74999" 'kubectl -n hard-priority get pods -l app=settler -o jsonpath="{.items[*].spec.priority}" | grep -Eq "^74999 74999$"'
frozen "payments-top was not touched" h06 priorityclass/payments-top default '{.metadata.uid} {.value}'

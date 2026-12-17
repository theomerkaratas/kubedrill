source /questions/_shared/exam.sh
soon "The mirror Pod is running" '[ "$(kubectl get pod nx-status-cka-control-plane -o jsonpath={.status.phase})" = Running ]'
run "It is owned by the Node" '[ "$(kubectl get pod nx-status-cka-control-plane -o jsonpath="{.metadata.ownerReferences[0].kind}")" = Node ]'

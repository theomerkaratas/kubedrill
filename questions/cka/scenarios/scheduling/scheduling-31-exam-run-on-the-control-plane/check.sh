source /questions/_shared/exam.sh
like "Selected by label" sx-admin pod/node-report '{.spec.nodeSelector}' 'control-plane'
soon "It runs on the control plane" '[ "$(kubectl -n sx-admin get pod node-report -o jsonpath="{.status.phase} {.spec.nodeName}")" = "Running cka-control-plane" ]'

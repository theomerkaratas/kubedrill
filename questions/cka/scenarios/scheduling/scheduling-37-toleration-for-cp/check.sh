source /questions/_shared/exam.sh
soon "It runs on the control plane" '[ "$(kubectl -n scheduling-37 get pod inspector -o jsonpath="{.spec.nodeName} {.status.phase}")" = "cka-control-plane Running" ]'
like "It has a nodeSelector or affinity" scheduling-37 pod/inspector '{.spec.nodeSelector}{.spec.affinity}' 'control-plane'

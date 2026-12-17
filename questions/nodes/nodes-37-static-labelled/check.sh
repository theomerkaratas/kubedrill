source /questions/_shared/exam.sh
soon "The mirror Pod is running with the label" '[ "$(kubectl get pod nodes-37-cache-cka-control-plane -o jsonpath="{.metadata.labels.tier} {.status.phase}")" = "edge-35 Running" ]'

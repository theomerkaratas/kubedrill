source /questions/_shared/exam.sh
like "No hostNetwork" security-38 pod/exporter '{.spec.hostNetwork}' '^(false)?$'
soon "exporter runs" '[ "$(kubectl -n security-38 get pod exporter -o jsonpath="{.status.phase}")" = Running ]'

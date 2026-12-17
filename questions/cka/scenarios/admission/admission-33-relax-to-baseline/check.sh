source /questions/_shared/exam.sh
eq "enforce=baseline" default namespace/admission-33 '{.metadata.labels.pod-security\.kubernetes\.io/enforce}' baseline
soon "web is running" '[ "$(kubectl -n admission-33 get pod web -o jsonpath="{.status.phase}")" = Running ]'

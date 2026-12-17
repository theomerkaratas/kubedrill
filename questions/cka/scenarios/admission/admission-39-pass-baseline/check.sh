source /questions/_shared/exam.sh
soon "tool is running" '[ "$(kubectl -n admission-39 get pod tool -o jsonpath="{.status.phase}")" = Running ]'
eq "The Namespace still enforces baseline" default namespace/admission-39 '{.metadata.labels.pod-security\.kubernetes\.io/enforce}' baseline

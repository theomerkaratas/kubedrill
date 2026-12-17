source /questions/_shared/exam.sh
eq "warn=restricted" default namespace/admission-32 '{.metadata.labels.pod-security\.kubernetes\.io/warn}' restricted
run "Nothing is enforced" '[ -z "$(kubectl get namespace admission-32 -o jsonpath="{.metadata.labels.pod-security\.kubernetes\.io/enforce}")" ]'

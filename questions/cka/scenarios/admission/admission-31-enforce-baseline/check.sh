source /questions/_shared/exam.sh
eq "enforce=baseline" default namespace/admission-31 '{.metadata.labels.pod-security\.kubernetes\.io/enforce}' baseline
run "A privileged Pod is rejected" '! kubectl -n admission-31 run bad --image=nginx:1.27-alpine --privileged --dry-run=server'

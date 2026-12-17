source /questions/_shared/exam.sh
eq "warn is restricted" default namespace/jx-soft '{.metadata.labels.pod-security\.kubernetes\.io/warn}' restricted
eq "Nothing is enforced" default namespace/jx-soft '{.metadata.labels.pod-security\.kubernetes\.io/enforce}' ''

source /questions/_shared/exam.sh
eq "The quota is unchanged" hardtasks-33 quota/cap '{.spec.hard.requests\.cpu}' 200m
soon "4 Pods are ready" '[ "$(kubectl -n hardtasks-33 get deploy batch -o jsonpath="{.status.readyReplicas}")" = 4 ]'

source /questions/_shared/exam.sh
eq "Parallel" workloads-41 sts/workers '{.spec.podManagementPolicy}' Parallel
soon "3 ready" '[ "$(kubectl -n workloads-41 get sts workers -o jsonpath="{.status.readyReplicas}")" = 3 ]'

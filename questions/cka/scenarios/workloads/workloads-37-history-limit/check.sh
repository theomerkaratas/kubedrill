source /questions/_shared/exam.sh
eq "History limit 5" workloads-37 deploy/api '{.spec.revisionHistoryLimit}' 5
eq "Deadline 120s" workloads-37 deploy/api '{.spec.progressDeadlineSeconds}' 120

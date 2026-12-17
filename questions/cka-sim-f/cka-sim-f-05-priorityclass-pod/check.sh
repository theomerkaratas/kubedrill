source /questions/_shared/exam.sh
eq "PriorityClass f-batch-low has value 42000" default priorityclass/f-batch-low '{.value}' 42000
eq "The Pod uses it" f-batch pod/report-runner '{.spec.priorityClassName}' f-batch-low
eq "Same image" f-batch pod/report-runner '{.spec.containers[0].image}' busybox:1.36

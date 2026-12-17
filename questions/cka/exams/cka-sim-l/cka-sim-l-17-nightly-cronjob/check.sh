source /questions/_shared/exam.sh
C=cronjob/tidy-up
eq "Schedule is 02:30 every day" l-nightly $C '{.spec.schedule}' '30 2 * * *'
eq "Overlapping runs are skipped" l-nightly $C '{.spec.concurrencyPolicy}' Forbid
eq "2 successful Jobs are kept" l-nightly $C '{.spec.successfulJobsHistoryLimit}' 2
eq "4 failed Jobs are kept" l-nightly $C '{.spec.failedJobsHistoryLimit}' 4
eq "Image is busybox:1.36" l-nightly $C '{.spec.jobTemplate.spec.template.spec.containers[0].image}' busybox:1.36

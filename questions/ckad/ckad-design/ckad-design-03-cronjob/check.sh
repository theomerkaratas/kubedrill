source /questions/_shared/exam.sh
eq "Schedule is every 15 minutes" ckad-cronjob cronjob/cleanup '{.spec.schedule}' '*/15 * * * *'
eq "Image is busybox:1.36" ckad-cronjob cronjob/cleanup '{.spec.jobTemplate.spec.template.spec.containers[0].image}' busybox:1.36
like "Runs date" ckad-cronjob cronjob/cleanup '{.spec.jobTemplate.spec.template.spec.containers[0].command}{.spec.jobTemplate.spec.template.spec.containers[0].args}' 'date'
eq "concurrencyPolicy is Forbid" ckad-cronjob cronjob/cleanup '{.spec.concurrencyPolicy}' Forbid
eq "2 successful Jobs are kept" ckad-cronjob cronjob/cleanup '{.spec.successfulJobsHistoryLimit}' 2
eq "1 failed Job is kept" ckad-cronjob cronjob/cleanup '{.spec.failedJobsHistoryLimit}' 1

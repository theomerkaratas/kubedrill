source /questions/_shared/exam.sh
eq "Schedule" wx-reports cronjob/nightly-report '{.spec.schedule}' '30 2 * * *'
eq "No overlapping runs" wx-reports cronjob/nightly-report '{.spec.concurrencyPolicy}' Forbid
eq "2 successful kept" wx-reports cronjob/nightly-report '{.spec.successfulJobsHistoryLimit}' 2
eq "4 failed kept" wx-reports cronjob/nightly-report '{.spec.failedJobsHistoryLimit}' 4
eq "Deadline 120s" wx-reports cronjob/nightly-report '{.spec.jobTemplate.spec.activeDeadlineSeconds}' 120

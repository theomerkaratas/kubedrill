source /questions/_shared/exam.sh
C=cronjob/db-prune
eq "Runs every 15 minutes" g-jobs $C '{.spec.schedule}' '*/15 * * * *'
eq "No overlapping runs" g-jobs $C '{.spec.concurrencyPolicy}' Forbid
eq "Deadline is 120s" g-jobs $C '{.spec.jobTemplate.spec.activeDeadlineSeconds}' 120
eq "At most 2 retries" g-jobs $C '{.spec.jobTemplate.spec.backoffLimit}' 2

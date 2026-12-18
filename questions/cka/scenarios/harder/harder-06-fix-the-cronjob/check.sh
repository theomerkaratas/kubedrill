source /questions/_shared/constraint.sh
eq "Runs every 10 minutes" harder-06 cronjob/report '{.spec.schedule}' '*/10 * * * *'
eq "Is not suspended" harder-06 cronjob/report '{.spec.suspend}' false
eq "Never runs two Jobs at once" harder-06 cronjob/report '{.spec.concurrencyPolicy}' Forbid
eq "Keeps 2 successful Jobs" harder-06 cronjob/report '{.spec.successfulJobsHistoryLimit}' 2
eq "Keeps 1 failed Job" harder-06 cronjob/report '{.spec.failedJobsHistoryLimit}' 1
eq "Pods of finished Jobs go after 5 minutes" harder-06 cronjob/report '{.spec.jobTemplate.spec.ttlSecondsAfterFinished}' 300
eq "Runs as ServiceAccount reporter" harder-06 cronjob/report '{.spec.jobTemplate.spec.template.spec.serviceAccountName}' reporter
soon "Job report-now completed" '[ "$(kubectl -n harder-06 get job report-now -o jsonpath="{.status.succeeded}")" = 1 ]'
frozen "The CronJob was edited, not recreated" h06 cronjob/report harder-06 '{.metadata.uid}'

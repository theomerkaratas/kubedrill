source /questions/_shared/learn.sh
check "CronJob cleanup runs every 15 minutes" is wl07 cronjob/cleanup '{.spec.schedule}' '*/15 * * * *'
check "Job cleanup-now completed" is wl07 job/cleanup-now '{.status.succeeded}' 1

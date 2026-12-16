source /questions/_shared/learn.sh
check "The CronJob is suspended" is wl14 cronjob/backup '{.spec.suspend}' 'true'

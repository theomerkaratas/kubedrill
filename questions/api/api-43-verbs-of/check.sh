source /questions/_shared/exam.sh
run "CronJobs with their verbs" 'grep -i cronjobs /course/api/43/batch.txt | grep -q watch'

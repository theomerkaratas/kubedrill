source /questions/_shared/exam.sh
eq "Schedule" workloads-40 cronjob/standup '{.spec.schedule}' '0 9 * * 1-5'
eq "Time zone" workloads-40 cronjob/standup '{.spec.timeZone}' Europe/Istanbul

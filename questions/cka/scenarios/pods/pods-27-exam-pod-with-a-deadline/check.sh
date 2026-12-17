source /questions/_shared/exam.sh
eq "Deadline" ox-time pod/scan '{.spec.activeDeadlineSeconds}' 3600
eq "Never restarted" ox-time pod/scan '{.spec.restartPolicy}' Never

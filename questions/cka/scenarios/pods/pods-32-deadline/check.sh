source /questions/_shared/exam.sh
eq "3600 seconds" pods-32 pod/bounded '{.spec.activeDeadlineSeconds}' 3600

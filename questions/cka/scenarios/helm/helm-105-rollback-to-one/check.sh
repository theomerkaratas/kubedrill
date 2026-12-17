source /questions/_shared/exam.sh
eq "The message is v1 again" helm-105 configmap/portal-hello '{.data.message}' v1
run "It was done with a rollback" 'helm history portal -n helm-105 | grep -qi "Rollback to 1"'

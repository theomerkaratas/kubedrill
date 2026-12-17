source /questions/_shared/exam.sh
like "preStop sleeps" ox-stop pod/front '{.spec.containers[0].lifecycle.preStop}' 'sleep'
eq "Grace period" ox-stop pod/front '{.spec.terminationGracePeriodSeconds}' 45

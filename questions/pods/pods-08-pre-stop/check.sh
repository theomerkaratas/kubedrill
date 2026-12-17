source /questions/_shared/learn.sh
check "The grace period is 45s" is pd08 pod/app '{.spec.terminationGracePeriodSeconds}' '45'
check "The hook sleeps" is pd08 pod/app '{.spec.containers[0].lifecycle.preStop.exec.command}' '["sleep","5"]'

source /questions/_shared/exam.sh
eq "Every 10 seconds" pods-31 pod/watched '{.spec.containers[0].livenessProbe.periodSeconds}' 10
like "It checks the file" pods-31 pod/watched '{.spec.containers[0].livenessProbe.exec.command}' '/tmp/alive'

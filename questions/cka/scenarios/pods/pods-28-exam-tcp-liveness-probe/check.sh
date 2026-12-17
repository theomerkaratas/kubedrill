source /questions/_shared/exam.sh
eq "TCP port" ox-live pod/broker '{.spec.containers[0].livenessProbe.tcpSocket.port}' 80
eq "Delay" ox-live pod/broker '{.spec.containers[0].livenessProbe.initialDelaySeconds}' 15
eq "Period" ox-live pod/broker '{.spec.containers[0].livenessProbe.periodSeconds}' 7

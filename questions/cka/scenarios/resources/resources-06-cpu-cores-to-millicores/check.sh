source /questions/_shared/exam.sh
eq "CPU request is 50m" resources-6 pod/half '{.spec.containers[0].resources.requests.cpu}' 50m

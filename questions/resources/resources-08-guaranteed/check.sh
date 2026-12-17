source /questions/_shared/exam.sh
eq "QoS is Guaranteed" resources-8 pod/steady '{.status.qosClass}' Guaranteed
eq "Memory is 96Mi" resources-8 pod/steady '{.spec.containers[0].resources.requests.memory}' 96Mi

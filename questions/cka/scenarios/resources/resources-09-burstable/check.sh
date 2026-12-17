source /questions/_shared/exam.sh
eq "Request 64Mi" resources-9 pod/spiky '{.spec.containers[0].resources.requests.memory}' 64Mi
eq "Limit 256Mi" resources-9 pod/spiky '{.spec.containers[0].resources.limits.memory}' 256Mi
eq "QoS is Burstable" resources-9 pod/spiky '{.status.qosClass}' Burstable

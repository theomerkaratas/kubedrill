source /questions/_shared/exam.sh
eq "Limit is 128Mi" resources-7 pod/conv '{.spec.containers[0].resources.limits.memory}' 128Mi
eq "Request is 64Mi" resources-7 pod/conv '{.spec.containers[0].resources.requests.memory}' 64Mi

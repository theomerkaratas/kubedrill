source /questions/_shared/exam.sh
eq "Request 200Mi" resources-15 pod/scratch '{.spec.containers[0].resources.requests.ephemeral-storage}' 200Mi
eq "Limit 1Gi" resources-15 pod/scratch '{.spec.containers[0].resources.limits.ephemeral-storage}' 1Gi

source /questions/_shared/exam.sh
eq "Main container CPU" wx-batch deployment/render '{.spec.template.spec.containers[0].resources.requests.cpu}' 100m
eq "Init container CPU" wx-batch deployment/render '{.spec.template.spec.initContainers[0].resources.requests.cpu}' 100m
eq "3 ready replicas" wx-batch deployment/render '{.status.readyReplicas}' 3

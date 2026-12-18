source /questions/_shared/exam.sh
eq "CPU request is 100m" ckad-quota-requirements deploy/batch '{.spec.template.spec.containers[0].resources.requests.cpu}' 100m
eq "Memory request is 64Mi" ckad-quota-requirements deploy/batch '{.spec.template.spec.containers[0].resources.requests.memory}' 64Mi
eq "CPU limit is 200m" ckad-quota-requirements deploy/batch '{.spec.template.spec.containers[0].resources.limits.cpu}' 200m
eq "Memory limit is 128Mi" ckad-quota-requirements deploy/batch '{.spec.template.spec.containers[0].resources.limits.memory}' 128Mi
eq "The quota is unchanged" ckad-quota-requirements resourcequota/compute '{.spec.hard.limits\.memory}' 1Gi
up "2 replicas are rolled out" ckad-quota-requirements deploy/batch
eq "2 replicas are ready" ckad-quota-requirements deploy/batch '{.status.readyReplicas}' 2

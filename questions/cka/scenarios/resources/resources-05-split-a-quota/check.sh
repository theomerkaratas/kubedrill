source /questions/_shared/exam.sh
R='{.spec.template.spec.containers[0].resources'
eq "CPU request is a quarter of the quota" analytics deploy/workers "$R.requests.cpu}" 250m
eq "Memory request is a quarter of the quota" analytics deploy/workers "$R.requests.memory}" 256Mi
eq "CPU limit is a quarter of the quota" analytics deploy/workers "$R.limits.cpu}" 500m
eq "Memory limit is a quarter of the quota" analytics deploy/workers "$R.limits.memory}" 512Mi
eq "All 4 replicas are ready" analytics deploy/workers '{.status.readyReplicas}' 4
eq "The quota was not changed" analytics resourcequota/budget '{.spec.hard.requests\.memory}' 1Gi

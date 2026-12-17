source /questions/_shared/exam.sh
eq "All 3 replicas are ready" e-events sts/broker '{.status.readyReplicas}' 3
eq "The readiness probe checks port 80" e-events sts/broker '{.spec.template.spec.containers[0].readinessProbe.httpGet.port}' 80

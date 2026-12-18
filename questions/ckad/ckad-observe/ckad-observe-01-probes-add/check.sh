source /questions/_shared/exam.sh
eq "Startup probe is a TCP check on 80" ckad-probes-add deploy/shop '{.spec.template.spec.containers[0].startupProbe.tcpSocket.port}' 80
eq "Startup probe period is 2" ckad-probes-add deploy/shop '{.spec.template.spec.containers[0].startupProbe.periodSeconds}' 2
eq "Startup probe failureThreshold is 30" ckad-probes-add deploy/shop '{.spec.template.spec.containers[0].startupProbe.failureThreshold}' 30
eq "Readiness probe is GET / on 80" ckad-probes-add deploy/shop '{.spec.template.spec.containers[0].readinessProbe.httpGet.path}{.spec.template.spec.containers[0].readinessProbe.httpGet.port}' '/80'
eq "Readiness delay 3, period 5" ckad-probes-add deploy/shop '{.spec.template.spec.containers[0].readinessProbe.initialDelaySeconds} {.spec.template.spec.containers[0].readinessProbe.periodSeconds}' '3 5'
eq "Liveness probe is GET / on 80" ckad-probes-add deploy/shop '{.spec.template.spec.containers[0].livenessProbe.httpGet.path}{.spec.template.spec.containers[0].livenessProbe.httpGet.port}' '/80'
eq "Liveness delay 10, period 10, threshold 2" ckad-probes-add deploy/shop '{.spec.template.spec.containers[0].livenessProbe.initialDelaySeconds} {.spec.template.spec.containers[0].livenessProbe.periodSeconds} {.spec.template.spec.containers[0].livenessProbe.failureThreshold}' '10 10 2'
up "The rollout is complete" ckad-probes-add deploy/shop

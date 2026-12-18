source /questions/_shared/exam.sh
eq "Image is unchanged" ckad-probe-fix deploy/portal '{.spec.template.spec.containers[0].image}' nginx:1.27-alpine
eq "Liveness probe path works" ckad-probe-fix deploy/portal '{.spec.template.spec.containers[0].livenessProbe.httpGet.path}' '/'
eq "Readiness probe checks port 80" ckad-probe-fix deploy/portal '{.spec.template.spec.containers[0].readinessProbe.httpGet.port}' 80
up "The rollout is complete" ckad-probe-fix deploy/portal
soon "No Pod restarts" '[ "$(kubectl -n ckad-probe-fix get pods -l app=portal -o jsonpath="{.items[*].status.containerStatuses[0].restartCount}" | tr " " "\n" | grep -vc "^0$")" = 0 ]'

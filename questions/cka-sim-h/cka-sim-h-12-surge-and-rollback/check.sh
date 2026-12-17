source /questions/_shared/exam.sh
D=deploy/stream-ui
eq "3 replicas" h-stream $D '{.spec.replicas}' 3
eq "maxUnavailable is 30%" h-stream $D '{.spec.strategy.rollingUpdate.maxUnavailable}' 30%
eq "maxSurge is 45%" h-stream $D '{.spec.strategy.rollingUpdate.maxSurge}' 45%
check "The revision after the upgrade is recorded" file_is /course/sim-h/12/revision.txt 2
eq "It is back on nginx:1.26-alpine" h-stream $D '{.spec.template.spec.containers[0].image}' nginx:1.26-alpine
run "nginx:1.27-alpine was rolled out before" 'kubectl -n h-stream get rs -o jsonpath="{.items[*].spec.template.spec.containers[0].image}" | grep -q "nginx:1.27-alpine"'

source /questions/_shared/exam.sh
eq "Image is nginx:1.27-alpine" ckad-rolling-update deploy/web '{.spec.template.spec.containers[0].image}' nginx:1.27-alpine
eq "maxSurge is 1" ckad-rolling-update deploy/web '{.spec.strategy.rollingUpdate.maxSurge}' 1
eq "maxUnavailable is 0" ckad-rolling-update deploy/web '{.spec.strategy.rollingUpdate.maxUnavailable}' 0
eq "Still 4 replicas" ckad-rolling-update deploy/web '{.spec.replicas}' 4
up "The rollout is complete" ckad-rolling-update deploy/web

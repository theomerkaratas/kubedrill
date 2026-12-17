source /questions/_shared/constraint.sh
eq "maxUnavailable is 0" hard-rollout deploy/tickets '{.spec.strategy.rollingUpdate.maxUnavailable}' 0
eq "maxSurge is 1" hard-rollout deploy/tickets '{.spec.strategy.rollingUpdate.maxSurge}' 1
eq "It runs nginx:1.29-alpine" hard-rollout deploy/tickets '{.spec.template.spec.containers[0].image}' nginx:1.29-alpine
up "The rollout is complete" hard-rollout deploy/tickets
run "History shows the change cause" 'kubectl -n hard-rollout rollout history deploy tickets | grep -q "security update"'
run "revision has the current revision number" '[ -s /course/hard/15/revision ] && [ "$(tr -d "[:space:]" < /course/hard/15/revision)" = "$(kubectl -n hard-rollout get deploy tickets -o jsonpath="{.metadata.annotations.deployment\.kubernetes\.io/revision}")" ]'

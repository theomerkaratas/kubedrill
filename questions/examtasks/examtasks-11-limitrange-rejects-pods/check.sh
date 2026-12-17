source /questions/_shared/constraint.sh
eq "The memory limit is 192Mi" ml-batch deploy/trainer '{.spec.template.spec.containers[0].resources.limits.memory}' 192Mi
up "trainer is running" ml-batch deploy/trainer
frozen "The LimitRange was not touched" t11 limitrange/container-bounds ml-batch '{.metadata.uid} {.spec}'

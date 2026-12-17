source /questions/_shared/exam.sh
eq "Limit is the maximum" jx-max deployment/render '{.spec.template.spec.containers[0].resources.limits.memory}' 256Mi
up "render is running" jx-max deployment/render

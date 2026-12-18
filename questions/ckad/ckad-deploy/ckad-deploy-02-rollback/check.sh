source /questions/_shared/exam.sh
eq "Image is nginx:1.27-alpine again" ckad-rollback deploy/api '{.spec.template.spec.containers[0].image}' nginx:1.27-alpine
like "The Deployment went through three revisions" ckad-rollback deploy/api '{.metadata.annotations.deployment\.kubernetes\.io/revision}' '^3$'
up "The rollout is complete" ckad-rollback deploy/api

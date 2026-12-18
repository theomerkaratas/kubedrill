source /questions/_shared/exam.sh
eq "Strategy is Recreate" ckad-recreate-strategy deploy/report '{.spec.strategy.type}' Recreate
eq "Image is nginx:1.27-alpine" ckad-recreate-strategy deploy/report '{.spec.template.spec.containers[0].image}' nginx:1.27-alpine
eq "Change cause is recorded" ckad-recreate-strategy deploy/report '{.metadata.annotations.kubernetes\.io/change-cause}' 'upgrade to 1.27'
up "The rollout is complete" ckad-recreate-strategy deploy/report

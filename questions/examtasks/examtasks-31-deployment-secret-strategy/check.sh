source /questions/_shared/exam.sh
T='{.spec.template.spec.containers[0]'
eq "DB_PASSWORD comes from Secret portal-db" team-hydra deploy/portal "$T.env[?(@.name==\"DB_PASSWORD\")].valueFrom.secretKeyRef.name}" portal-db
eq "... from the key password" team-hydra deploy/portal "$T.env[?(@.name==\"DB_PASSWORD\")].valueFrom.secretKeyRef.key}" password
eq "maxUnavailable is 0" team-hydra deploy/portal '{.spec.strategy.rollingUpdate.maxUnavailable}' 0
eq "maxSurge is 1" team-hydra deploy/portal '{.spec.strategy.rollingUpdate.maxSurge}' 1
eq "The image is nginx:1.28-alpine" team-hydra deploy/portal "$T.image}" nginx:1.28-alpine
up "The rollout is complete" team-hydra deploy/portal

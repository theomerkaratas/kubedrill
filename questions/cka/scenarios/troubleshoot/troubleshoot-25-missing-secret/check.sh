source /questions/_shared/learn.sh
up() { kubectl -n ts25 rollout status deploy/web --timeout=20s; }
check "Deployment web is fully rolled out" up
check "It reads key password" is ts25 deployment/web '{.spec.template.spec.containers[0].env[0].valueFrom.secretKeyRef.key}' 'password'

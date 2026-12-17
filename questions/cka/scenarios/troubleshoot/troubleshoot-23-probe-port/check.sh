source /questions/_shared/learn.sh
up() { kubectl -n ts23 rollout status deploy/web --timeout=20s; }
check "Deployment web is fully rolled out" up
check "The probe checks port 80" is ts23 deployment/web '{.spec.template.spec.containers[0].readinessProbe.httpGet.port}' '80'

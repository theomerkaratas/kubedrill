source /questions/_shared/troubleshoot.sh
check "The liveness probe still exists and checks port 80" is ts-docs deployment/handbook '{.spec.template.spec.containers[0].livenessProbe.httpGet.port}' 80
check "Deployment handbook is running" rolled_out ts-docs handbook

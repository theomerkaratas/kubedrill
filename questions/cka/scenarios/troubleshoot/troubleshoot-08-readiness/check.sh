source /questions/_shared/troubleshoot.sh
check "The readiness probe still exists and requests /" is ts-news deployment/feed '{.spec.template.spec.containers[0].readinessProbe.httpGet.path}' /
check "Deployment feed is running" rolled_out ts-news feed

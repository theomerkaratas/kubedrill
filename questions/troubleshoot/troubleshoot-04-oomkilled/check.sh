source /questions/_shared/troubleshoot.sh
check "The memory limit is 512Mi" is ts-reports deployment/renderer '{.spec.template.spec.containers[0].resources.limits.memory}' 512Mi
check "Deployment renderer is running" rolled_out ts-reports renderer

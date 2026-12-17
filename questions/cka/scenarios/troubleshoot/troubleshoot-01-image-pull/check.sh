source /questions/_shared/troubleshoot.sh
check "Deployment catalog uses image nginx:1.25-alpine" is ts-store deployment/catalog '{.spec.template.spec.containers[0].image}' nginx:1.25-alpine
check "Deployment catalog is running" rolled_out ts-store catalog

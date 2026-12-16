source /questions/_shared/troubleshoot.sh
check "Service prices is still in ts-api" is ts-api service/prices '{.spec.ports[0].port}' 80
check "No Service was added to ts-web" is ts-web service '{.items[*].metadata.name}' ""
check "Deployment shopfront is running" rolled_out ts-web shopfront

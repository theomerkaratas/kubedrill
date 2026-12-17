source /questions/_shared/troubleshoot.sh
check "Service crm-db selects the database Pods" is ts-crm service/crm-db '{.spec.selector.app}' database
check "The init container was not removed" is ts-crm deployment/crm '{.spec.template.spec.initContainers[0].name}' wait-for-db
check "Deployment crm is running" rolled_out ts-crm crm

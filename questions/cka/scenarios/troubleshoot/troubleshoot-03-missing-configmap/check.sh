source /questions/_shared/troubleshoot.sh
check "ConfigMap indexer-settings has mode=production" is ts-search configmap/indexer-settings '{.data.mode}' production
check "Deployment indexer is running" rolled_out ts-search indexer

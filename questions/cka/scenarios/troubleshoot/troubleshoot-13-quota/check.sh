source /questions/_shared/troubleshoot.sh
check "ResourceQuota team-quota still exists, with room for 4 Pods" is ts-chat resourcequota/team-quota '{.spec.hard.pods}' 4
check "Deployment bot still wants 4 replicas" is ts-chat deployment/bot '{.spec.replicas}' 4
check "All 4 replicas are running" rolled_out ts-chat bot

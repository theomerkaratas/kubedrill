source /questions/_shared/learn.sh
check "Pod api-probe uses ServiceAccount vault-viewer" is project-falcon pod/api-probe '{.spec.serviceAccountName}' 'vault-viewer'
check "Pod api-probe uses image nginx:1-alpine" is project-falcon pod/api-probe '{.spec.containers[0].image}' 'nginx:1-alpine'
listed() { on "$CONTROLPLANE" "grep -q '\"SecretList\"' /course/sim-a/9/result.json && grep -q 'falcon-db' /course/sim-a/9/result.json"; }
check "result.json holds the Secrets from the API" listed

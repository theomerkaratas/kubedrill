source /questions/_shared/learn.sh
check "Pod config-probe uses ServiceAccount config-viewer" is project-heron pod/config-probe '{.spec.serviceAccountName}' 'config-viewer'
check "Pod config-probe uses image nginx:1-alpine" is project-heron pod/config-probe '{.spec.containers[0].image}' 'nginx:1-alpine'
listed() { on "$CONTROLPLANE" "grep -q '\"ConfigMapList\"' /course/sim-b/9/result.json && grep -q 'heron-settings' /course/sim-b/9/result.json"; }
check "result.json holds the ConfigMaps from the API" listed

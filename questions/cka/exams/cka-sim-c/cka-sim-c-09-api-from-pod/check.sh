source /questions/_shared/learn.sh
check "Pod pod-probe uses ServiceAccount pod-viewer" is project-stork pod/pod-probe '{.spec.serviceAccountName}' 'pod-viewer'
check "Pod pod-probe uses image nginx:1-alpine" is project-stork pod/pod-probe '{.spec.containers[0].image}' 'nginx:1-alpine'
listed() { on "$CONTROLPLANE" "grep -q '\"PodList\"' /course/sim-c/9/result.json && grep -q 'pod-probe' /course/sim-c/9/result.json"; }
check "result.json holds the Pods from the API" listed

is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "Namespace k-platform exists" kubectl get namespace k-platform
check "Deployment frontend-v2 runs in k-platform" kubectl -n k-platform get deployment frontend-v2
check "Deployment backend-v2 runs in k-platform" kubectl -n k-platform get deployment backend-v2
svcs() { kubectl -n k-platform get service frontend-v2 backend-v2; }
check "Both Services have the suffix" svcs
check "The resources are annotated with owner: team-nova" is k-platform deployment/backend-v2 '{.metadata.annotations.owner}' team-nova
check "The Namespace is part of the kustomization" on "$CONTROLPLANE" 'KUBECONFIG=/etc/kubernetes/admin.conf kubectl kustomize /course/k19/platform | grep -q "^kind: Namespace"'

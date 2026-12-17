is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "drift.diff shows the changed replica count" on "$CONTROLPLANE" 'f=/course/k18/drift.diff; grep -Eq "^-.*replicas: 4" $f && grep -Eq "^\+.*replicas: 2" $f'
check "drift.diff shows the changed image" on "$CONTROLPLANE" 'f=/course/k18/drift.diff; grep -Eq "^-.*nginx:1.26-alpine" $f && grep -Eq "^\+.*nginx:1.27-alpine" $f'
check "The Deployment has 2 replicas again" is k-drift deployment/gateway '{.spec.replicas}' 2
check "The Deployment runs nginx:1.27-alpine again" is k-drift deployment/gateway '{.spec.template.spec.containers[0].image}' nginx:1.27-alpine

is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "The Deployment has 2 replicas" is k-payments deployment/payments-api '{.spec.replicas}' 2
check "The PodDisruptionBudget keeps 1 Pod available" is k-payments pdb/payments-api '{.spec.minAvailable}' 1
check "The PodDisruptionBudget selects the Pods" is k-payments pdb/payments-api '{.spec.selector.matchLabels.app}' payments-api
base() { kubectl -n k-payments get pdb payments-api && on "$CONTROLPLANE" 'out=$(KUBECONFIG=/etc/kubernetes/admin.conf kubectl kustomize /course/k25/base) && ! grep -q PodDisruptionBudget <<<"$out"'; }
check "The PodDisruptionBudget is not part of the base" base

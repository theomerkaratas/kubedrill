is() { [ "$(kubectl -n "$1" get "$2" -o jsonpath="$3" 2>/dev/null)" = "$4" ]; }

check "The base contains the HPA" on "$CONTROLPLANE" 'kubectl kustomize /course/k10/base | grep -q HorizontalPodAutoscaler'
check "Staging HPA has maxReplicas 3" is k-checkout-staging hpa/checkout '{.spec.maxReplicas}' 3
check "Prod HPA has maxReplicas 6" is k-checkout-prod hpa/checkout '{.spec.maxReplicas}' 6
check "Prod HPA targets 70% CPU" is k-checkout-prod hpa/checkout '{.spec.metrics[0].resource.target.averageUtilization}' 70
check "Prod HPA targets Deployment checkout" is k-checkout-prod hpa/checkout '{.spec.scaleTargetRef.name}' checkout

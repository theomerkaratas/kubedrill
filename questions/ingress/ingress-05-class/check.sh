source /questions/_shared/learn.sh
check "IngressClass kubedrill-internal exists with the right controller" [ "$(kubectl get ingressclass kubedrill-internal -o jsonpath='{.spec.controller}')" = example.com/internal ]
check "Ingress admin uses it" is ig05 ingress/admin '{.spec.ingressClassName}' kubedrill-internal

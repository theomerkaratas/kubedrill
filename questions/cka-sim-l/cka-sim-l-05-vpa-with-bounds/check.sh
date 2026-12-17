source /questions/_shared/exam.sh
V=verticalpodautoscalers.autoscaling.k8s.io/orders-vpa
C='{.spec.resourcePolicy.containerPolicies[0]'
eq "It targets orders-api" l-orders $V '{.spec.targetRef.name}' orders-api
like "Update mode" l-orders $V '{.spec.updatePolicy.updateMode}' '^(Recreate|Auto)$'
eq "The container is named" l-orders $V "$C.containerName}" nginx
eq "Minimum CPU 450m" l-orders $V "$C.minAllowed.cpu}" 450m
eq "Minimum memory 500Mi" l-orders $V "$C.minAllowed.memory}" 500Mi
eq "Maximum CPU 900m" l-orders $V "$C.maxAllowed.cpu}" 900m
eq "Maximum memory 2Gi" l-orders $V "$C.maxAllowed.memory}" 2Gi

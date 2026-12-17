source /questions/_shared/learn.sh
check "blue has weight 0" is gw34 httproutes.gateway.networking.k8s.io/app '{.spec.rules[0].backendRefs[?(@.name=="blue")].weight}' '0'
check "green has weight 100" is gw34 httproutes.gateway.networking.k8s.io/app '{.spec.rules[0].backendRefs[?(@.name=="green")].weight}' '100'

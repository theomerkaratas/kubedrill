source /questions/_shared/learn.sh
r=httproutes.gateway.networking.k8s.io/release
check "web-v1 has weight 90" is gw29 $r '{.spec.rules[0].backendRefs[?(@.name=="web-v1")].weight}' 90
check "web-v2 has weight 10" is gw29 $r '{.spec.rules[0].backendRefs[?(@.name=="web-v2")].weight}' 10

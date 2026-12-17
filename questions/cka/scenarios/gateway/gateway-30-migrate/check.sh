source /questions/_shared/learn.sh
r=httproutes.gateway.networking.k8s.io/legacy
check "Gateway edge uses class kubedrill" is gw30 gateways.gateway.networking.k8s.io/edge '{.spec.gatewayClassName}' kubedrill
check "Route is attached to edge" is gw30 $r '{.spec.parentRefs[0].name}' edge
check "Same hostname" is gw30 $r '{.spec.hostnames[0]}' docs.example.com
check "Same path" is gw30 $r '{.spec.rules[0].matches[0].path.value}' /guides
check "Same backend" is gw30 $r '{.spec.rules[0].backendRefs[0].name}:{.spec.rules[0].backendRefs[0].port}' docs:3000
check "The Ingress still exists" kubectl -n gw30 get ingress legacy

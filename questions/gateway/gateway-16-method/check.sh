source /questions/_shared/learn.sh
check "Method is POST" is gw16 httproutes.gateway.networking.k8s.io/writes '{.spec.rules[0].matches[0].method}' 'POST'
check "Backend is ingest" is gw16 httproutes.gateway.networking.k8s.io/writes '{.spec.rules[0].backendRefs[0].name}' 'ingest'

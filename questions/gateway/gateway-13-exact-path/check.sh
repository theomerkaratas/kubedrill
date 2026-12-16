source /questions/_shared/learn.sh
check "Match type is Exact" is gw13 httproutes.gateway.networking.k8s.io/health '{.spec.rules[0].matches[0].path.type}' 'Exact'
check "Path is /healthz" is gw13 httproutes.gateway.networking.k8s.io/health '{.spec.rules[0].matches[0].path.value}' '/healthz'
check "Backend is status" is gw13 httproutes.gateway.networking.k8s.io/health '{.spec.rules[0].backendRefs[0].name}' 'status'

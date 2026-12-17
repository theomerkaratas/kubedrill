source /questions/_shared/learn.sh
check "Path is /status" is drgay45 httproutes.gateway.networking.k8s.io/status '{.spec.rules[0].matches[0].path.value}' '/status'
check "Backend is status-svc" is drgay45 httproutes.gateway.networking.k8s.io/status '{.spec.rules[0].backendRefs[0].name}' 'status-svc'

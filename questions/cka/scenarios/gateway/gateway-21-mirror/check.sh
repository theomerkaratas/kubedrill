source /questions/_shared/learn.sh
check "Requests are mirrored to app-next" is gw21 httproutes.gateway.networking.k8s.io/shadow '{.spec.rules[0].filters[0].requestMirror.backendRef.name}' 'app-next'
check "The real backend is app" is gw21 httproutes.gateway.networking.k8s.io/shadow '{.spec.rules[0].backendRefs[0].name}' 'app'

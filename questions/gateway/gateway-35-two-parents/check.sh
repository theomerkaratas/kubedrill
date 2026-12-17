source /questions/_shared/learn.sh
check "Attached to public" is gw35 httproutes.gateway.networking.k8s.io/status '{.spec.parentRefs[0].name}' 'public'
check "Attached to private" is gw35 httproutes.gateway.networking.k8s.io/status '{.spec.parentRefs[1].name}' 'private'

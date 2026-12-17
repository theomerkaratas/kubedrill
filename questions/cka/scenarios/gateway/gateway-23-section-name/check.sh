source /questions/_shared/learn.sh
check "Attached to Gateway web" is gw23 httproutes.gateway.networking.k8s.io/dashboard '{.spec.parentRefs[0].name}' 'web'
check "Only to listener internal" is gw23 httproutes.gateway.networking.k8s.io/dashboard '{.spec.parentRefs[0].sectionName}' 'internal'

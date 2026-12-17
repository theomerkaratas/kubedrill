source /questions/_shared/learn.sh
check "Attached to Gateway company" is gw24 httproutes.gateway.networking.k8s.io/team-app '{.spec.parentRefs[0].name}' 'company'
check "In Namespace default" is gw24 httproutes.gateway.networking.k8s.io/team-app '{.spec.parentRefs[0].namespace}' 'default'

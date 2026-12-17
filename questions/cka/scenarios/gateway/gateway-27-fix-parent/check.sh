source /questions/_shared/learn.sh
check "Attached to Gateway web" is gw27 httproutes.gateway.networking.k8s.io/blog '{.spec.parentRefs[0].name}' 'web'
check "Still sends to Service blog" is gw27 httproutes.gateway.networking.k8s.io/blog '{.spec.rules[0].backendRefs[0].name}' 'blog'

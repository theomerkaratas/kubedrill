source /questions/_shared/learn.sh
check "Path is /docs" is drgay43 httproutes.gateway.networking.k8s.io/docs '{.spec.rules[0].matches[0].path.value}' '/docs'
check "Backend is docs-svc" is drgay43 httproutes.gateway.networking.k8s.io/docs '{.spec.rules[0].backendRefs[0].name}' 'docs-svc'

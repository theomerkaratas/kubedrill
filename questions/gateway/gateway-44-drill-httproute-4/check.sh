source /questions/_shared/learn.sh
check "Path is /search" is drgay44 httproutes.gateway.networking.k8s.io/search '{.spec.rules[0].matches[0].path.value}' '/search'
check "Backend is search-svc" is drgay44 httproutes.gateway.networking.k8s.io/search '{.spec.rules[0].backendRefs[0].name}' 'search-svc'

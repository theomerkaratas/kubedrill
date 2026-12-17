source /questions/_shared/learn.sh
check "/api goes to api" is gw14 httproutes.gateway.networking.k8s.io/site '{.spec.rules[?(@.matches[0].path.value=="/api")].backendRefs[0].name}' 'api'
check "/img goes to images" is gw14 httproutes.gateway.networking.k8s.io/site '{.spec.rules[?(@.matches[0].path.value=="/img")].backendRefs[0].name}' 'images'

source /questions/_shared/learn.sh
check "Header name is x-env" is gw15 httproutes.gateway.networking.k8s.io/beta '{.spec.rules[0].matches[0].headers[0].name}' 'x-env'
check "Header value is canary" is gw15 httproutes.gateway.networking.k8s.io/beta '{.spec.rules[0].matches[0].headers[0].value}' 'canary'
check "Backend is web-canary" is gw15 httproutes.gateway.networking.k8s.io/beta '{.spec.rules[0].backendRefs[0].name}' 'web-canary'

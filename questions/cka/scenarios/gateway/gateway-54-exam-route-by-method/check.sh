source /questions/_shared/exam.sh
like "POST" gx-orders httproutes.gateway.networking.k8s.io/orders '{.spec.rules[?(@.matches[0].method=="POST")].backendRefs[0].name}' '^orders-write$'
like "GET" gx-orders httproutes.gateway.networking.k8s.io/orders '{.spec.rules[?(@.matches[0].method=="GET")].backendRefs[0].name}' '^orders-read$'

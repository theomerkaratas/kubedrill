source /questions/_shared/exam.sh
eq "POST goes to primary" gateway-64 httproutes.gateway.networking.k8s.io/rw '{.spec.rules[?(@.matches[0].method=="POST")].backendRefs[0].name}' primary
like "replica takes the rest" gateway-64 httproutes.gateway.networking.k8s.io/rw '{.spec.rules[*].backendRefs[*].name}' 'replica'

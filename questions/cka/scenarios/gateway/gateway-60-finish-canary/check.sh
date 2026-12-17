source /questions/_shared/exam.sh
eq "old gets 0" gateway-60 httproutes.gateway.networking.k8s.io/shop '{.spec.rules[0].backendRefs[?(@.name=="shop-old")].weight}' 0
eq "new gets 100" gateway-60 httproutes.gateway.networking.k8s.io/shop '{.spec.rules[0].backendRefs[?(@.name=="shop-new")].weight}' 100

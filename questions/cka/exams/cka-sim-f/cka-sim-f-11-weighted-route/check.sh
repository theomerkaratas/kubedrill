source /questions/_shared/exam.sh
R=httproutes.gateway.networking.k8s.io/store-route
eq "Attached to store-gateway" f-store $R '{.spec.parentRefs[0].name}' store-gateway
eq "75 to store-v1" f-store $R '{.spec.rules[0].backendRefs[?(/course/sim-f/11.name=="store-v1")].weight}' 75
eq "25 to store-v2" f-store $R '{.spec.rules[0].backendRefs[?(/course/sim-f/11.name=="store-v2")].weight}' 25

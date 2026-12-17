source /questions/_shared/exam.sh
R=httproutes.gateway.networking.k8s.io/pay
eq "Attached to pay-gw" e-pay $R '{.spec.parentRefs[0].name}' pay-gw
eq "Host pay.e.test" e-pay $R '{.spec.hostnames[0]}' pay.e.test
eq "90 to pay-v1" e-pay $R '{.spec.rules[0].backendRefs[?(/course/sim-e/13.name=="pay-v1")].weight}' 90
eq "10 to pay-v2" e-pay $R '{.spec.rules[0].backendRefs[?(/course/sim-e/13.name=="pay-v2")].weight}' 10

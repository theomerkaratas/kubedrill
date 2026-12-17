source /questions/_shared/exam.sh
R=httproutes.gateway.networking.k8s.io/storefront-split
eq "Attached to shared-gw" j-storefront $R '{.spec.parentRefs[0].name}' shared-gw
eq "In Namespace j-ingress-gw" j-storefront $R '{.spec.parentRefs[0].namespace}' j-ingress-gw
eq "v1 gets 75" j-storefront $R '{.spec.rules[0].backendRefs[?(/course/sim-j/9.name=="storefront-v1")].weight}' 75
eq "v2 gets 25" j-storefront $R '{.spec.rules[0].backendRefs[?(/course/sim-j/9.name=="storefront-v2")].weight}' 25

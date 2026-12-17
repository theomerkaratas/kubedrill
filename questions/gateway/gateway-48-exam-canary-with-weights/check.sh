source /questions/_shared/exam.sh
eq "v1 weight" gx-search httproutes.gateway.networking.k8s.io/search '{.spec.rules[0].backendRefs[?(@.name=="search-v1")].weight}' 90
eq "v2 weight" gx-search httproutes.gateway.networking.k8s.io/search '{.spec.rules[0].backendRefs[?(@.name=="search-v2")].weight}' 10

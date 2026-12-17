source /questions/_shared/exam.sh
eq "Hostname" gateway-58 httproutes.gateway.networking.k8s.io/news '{.spec.hostnames[0]}' news.kubedrill.local
eq "Parent" gateway-58 httproutes.gateway.networking.k8s.io/news '{.spec.parentRefs[0].name}' edge
eq "Backend" gateway-58 httproutes.gateway.networking.k8s.io/news '{.spec.rules[0].backendRefs[0].name}' news

source /questions/_shared/exam.sh
R=httproutes.gateway.networking.k8s.io/portal-route
eq "Attached to edge-gw" h-edge $R '{.spec.parentRefs[0].name}' edge-gw
eq "Only for portal.kubedrill.localhost" h-edge $R '{.spec.hostnames[*]}' portal.kubedrill.localhost
eq "Backend is portal-svc" h-edge $R '{.spec.rules[0].backendRefs[0].name}' portal-svc
eq "Port 80" h-edge $R '{.spec.rules[0].backendRefs[0].port}' 80

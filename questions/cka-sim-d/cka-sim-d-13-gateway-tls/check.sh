source /questions/_shared/exam.sh
G=gateways.gateway.networking.k8s.io/portal
R=httproutes.gateway.networking.k8s.io/portal
eq "Gateway uses class lab" d-portal $G '{.spec.gatewayClassName}' lab
eq "Listener https is on 443" d-portal $G '{.spec.listeners[?(/course/sim-d/13.name=="https")].port}' 443
eq "It speaks HTTPS" d-portal $G '{.spec.listeners[?(/course/sim-d/13.name=="https")].protocol}' HTTPS
eq "For host portal.d.test" d-portal $G '{.spec.listeners[?(/course/sim-d/13.name=="https")].hostname}' portal.d.test
eq "TLS uses Secret portal-tls" d-portal $G '{.spec.listeners[?(/course/sim-d/13.name=="https")].tls.certificateRefs[0].name}' portal-tls
eq "The route is attached to it" d-portal $R '{.spec.parentRefs[0].name}' portal
eq "The route has the host" d-portal $R '{.spec.hostnames[0]}' portal.d.test
eq "The route goes to portal" d-portal $R '{.spec.rules[0].backendRefs[0].name}' portal
eq "... on port 8080" d-portal $R '{.spec.rules[0].backendRefs[0].port}' 8080
eq "The Ingress is still there" d-portal ingress/portal '{.metadata.name}' portal

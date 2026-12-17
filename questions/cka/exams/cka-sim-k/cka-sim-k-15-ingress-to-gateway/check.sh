source /questions/_shared/exam.sh
G=gateways.gateway.networking.k8s.io/partner-gw
R=httproutes.gateway.networking.k8s.io/partner-route
eq "GatewayClass nginx" k-gateway $G '{.spec.gatewayClassName}' nginx
eq "Listener on port 80" k-gateway $G '{.spec.listeners[0].port}' 80
eq "Routes from all Namespaces" k-gateway $G '{.spec.listeners[0].allowedRoutes.namespaces.from}' All
eq "The route is attached to partner-gw" k-partner $R '{.spec.parentRefs[0].name}' partner-gw
eq "in Namespace k-gateway" k-partner $R '{.spec.parentRefs[0].namespace}' k-gateway
eq "Backend is partner-svc" k-partner $R '{.spec.rules[0].backendRefs[0].name}' partner-svc
gone "The Ingress is removed" k-partner ingress/partner-ingress

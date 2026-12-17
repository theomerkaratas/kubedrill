source /questions/_shared/exam.sh
G=gateways.gateway.networking.k8s.io/vega-gw
R=httproutes.gateway.networking.k8s.io/menu
eq "2 replicas are ready" team-vega deploy/menu '{.status.readyReplicas}' 2
eq "Service menu listens on 8080" team-vega svc/menu '{.spec.ports[0].port}' 8080
eq "Service menu forwards to 80" team-vega svc/menu '{.spec.ports[0].targetPort}' 80
eq "Gateway uses class lab" team-vega $G '{.spec.gatewayClassName}' lab
eq "Listener web is on port 80" team-vega $G '{.spec.listeners[?(@.name=="web")].port}' 80
eq "The route is attached to vega-gw" team-vega $R '{.spec.parentRefs[0].name}' vega-gw
eq "... to listener web" team-vega $R '{.spec.parentRefs[0].sectionName}' web
eq "Host is menu.vega.test" team-vega $R '{.spec.hostnames[0]}' menu.vega.test
eq "Path prefix /menu" team-vega $R '{.spec.rules[0].matches[0].path.value}' /menu
eq "Traffic goes to port 8080 of the Service" team-vega $R '{.spec.rules[0].backendRefs[0].port}' 8080

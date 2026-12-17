source /questions/_shared/exam.sh
eq "Attaches to listener web" gx-docs httproutes.gateway.networking.k8s.io/docs '{.spec.parentRefs[0].sectionName}' web
eq "The Gateway is unchanged" gx-docs gateways.gateway.networking.k8s.io/edge '{.spec.listeners[0].name}' web

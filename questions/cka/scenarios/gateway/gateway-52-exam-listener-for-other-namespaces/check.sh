source /questions/_shared/exam.sh
eq "From a selector" gx-infra gateways.gateway.networking.k8s.io/edge '{.spec.listeners[0].allowedRoutes.namespaces.from}' Selector
eq "The label" gx-infra gateways.gateway.networking.k8s.io/edge '{.spec.listeners[0].allowedRoutes.namespaces.selector.matchLabels.expose}' public

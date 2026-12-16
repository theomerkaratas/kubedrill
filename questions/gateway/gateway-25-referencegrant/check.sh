source /questions/_shared/learn.sh
check "It allows HTTPRoutes" is gw25 referencegrants.gateway.networking.k8s.io/from-default '{.spec.from[0].kind}' 'HTTPRoute'
check "From Namespace default" is gw25 referencegrants.gateway.networking.k8s.io/from-default '{.spec.from[0].namespace}' 'default'
check "To Services" is gw25 referencegrants.gateway.networking.k8s.io/from-default '{.spec.to[0].kind}' 'Service'

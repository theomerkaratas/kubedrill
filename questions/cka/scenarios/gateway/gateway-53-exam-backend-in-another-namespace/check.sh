source /questions/_shared/exam.sh
eq "From gx-front" gx-backend referencegrants.gateway.networking.k8s.io/allow-front '{.spec.from[0].namespace}' gx-front
eq "Kind HTTPRoute" gx-backend referencegrants.gateway.networking.k8s.io/allow-front '{.spec.from[0].kind}' HTTPRoute
eq "Only Service catalog" gx-backend referencegrants.gateway.networking.k8s.io/allow-front '{.spec.to[0].name}' catalog

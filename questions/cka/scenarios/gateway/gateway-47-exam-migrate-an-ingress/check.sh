source /questions/_shared/exam.sh
eq "Host" gx-shop httproutes.gateway.networking.k8s.io/shop '{.spec.hostnames[0]}' shop.example.com
like "/cart goes to cart" gx-shop httproutes.gateway.networking.k8s.io/shop '{.spec.rules[?(@.matches[0].path.value=="/cart")].backendRefs[0].name}' '^cart$'
like "/ goes to web" gx-shop httproutes.gateway.networking.k8s.io/shop '{.spec.rules[?(@.matches[0].path.value=="/")].backendRefs[0].name}' '^web$'
eq "The Ingress is still there" gx-shop ingress/shop '{.metadata.name}' shop

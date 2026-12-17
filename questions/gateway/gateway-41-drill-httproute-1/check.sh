source /questions/_shared/learn.sh
check "Path is /shop" is drgay41 httproutes.gateway.networking.k8s.io/shop '{.spec.rules[0].matches[0].path.value}' '/shop'
check "Backend is shop-svc" is drgay41 httproutes.gateway.networking.k8s.io/shop '{.spec.rules[0].backendRefs[0].name}' 'shop-svc'

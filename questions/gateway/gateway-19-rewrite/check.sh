source /questions/_shared/learn.sh
check "Filter type is URLRewrite" is gw19 httproutes.gateway.networking.k8s.io/shop '{.spec.rules[0].filters[0].type}' 'URLRewrite'
check "The prefix is replaced by /" is gw19 httproutes.gateway.networking.k8s.io/shop '{.spec.rules[0].filters[0].urlRewrite.path.replacePrefixMatch}' '/'
check "Backend is shop" is gw19 httproutes.gateway.networking.k8s.io/shop '{.spec.rules[0].backendRefs[0].name}' 'shop'

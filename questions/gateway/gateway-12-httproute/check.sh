source /questions/_shared/learn.sh
r=httproutes.gateway.networking.k8s.io/cart
check "Attached to Gateway web" is gw12 $r '{.spec.parentRefs[0].name}' web
check "Hostname is shop.example.com" is gw12 $r '{.spec.hostnames[0]}' shop.example.com
check "Matches path prefix /cart" is gw12 $r '{.spec.rules[0].matches[0].path.value}' /cart
check "Sends to Service cart:80" is gw12 $r '{.spec.rules[0].backendRefs[0].name}:{.spec.rules[0].backendRefs[0].port}' cart:80

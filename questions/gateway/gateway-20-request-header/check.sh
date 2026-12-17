source /questions/_shared/learn.sh
check "Header name is x-routed-by" is gw20 httproutes.gateway.networking.k8s.io/tagged '{.spec.rules[0].filters[0].requestHeaderModifier.add[0].name}' 'x-routed-by'
check "Header value is kubedrill" is gw20 httproutes.gateway.networking.k8s.io/tagged '{.spec.rules[0].filters[0].requestHeaderModifier.add[0].value}' 'kubedrill'

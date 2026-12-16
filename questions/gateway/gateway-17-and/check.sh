source /questions/_shared/learn.sh
check "The first match has the path" is gw17 httproutes.gateway.networking.k8s.io/admin '{.spec.rules[0].matches[0].path.value}' '/admin'
check "The same match has the header" is gw17 httproutes.gateway.networking.k8s.io/admin '{.spec.rules[0].matches[0].headers[0].value}' 'ops'

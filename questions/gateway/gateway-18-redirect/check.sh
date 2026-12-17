source /questions/_shared/learn.sh
check "Filter type is RequestRedirect" is gw18 httproutes.gateway.networking.k8s.io/to-https '{.spec.rules[0].filters[0].type}' 'RequestRedirect'
check "Scheme is https" is gw18 httproutes.gateway.networking.k8s.io/to-https '{.spec.rules[0].filters[0].requestRedirect.scheme}' 'https'
check "Status code is 301" is gw18 httproutes.gateway.networking.k8s.io/to-https '{.spec.rules[0].filters[0].requestRedirect.statusCode}' '301'

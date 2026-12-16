source /questions/_shared/learn.sh
check "Request timeout is 5s" is gw22 httproutes.gateway.networking.k8s.io/reports '{.spec.rules[0].timeouts.request}' '5s'

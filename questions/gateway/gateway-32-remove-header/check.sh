source /questions/_shared/learn.sh
check "The header is removed" is gw32 httproutes.gateway.networking.k8s.io/clean '{.spec.rules[0].filters[0].requestHeaderModifier.remove[0]}' 'x-internal-user'

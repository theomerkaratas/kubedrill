source /questions/_shared/exam.sh
eq "PathPrefix" gateway-59 httproutes.gateway.networking.k8s.io/split '{.spec.rules[0].matches[0].path.type}' PathPrefix
eq "/api" gateway-59 httproutes.gateway.networking.k8s.io/split '{.spec.rules[0].matches[0].path.value}' /api

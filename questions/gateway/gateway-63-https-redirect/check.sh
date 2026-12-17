source /questions/_shared/exam.sh
eq "Scheme https" gateway-63 httproutes.gateway.networking.k8s.io/force-tls '{.spec.rules[0].filters[0].requestRedirect.scheme}' https
eq "Status 301" gateway-63 httproutes.gateway.networking.k8s.io/force-tls '{.spec.rules[0].filters[0].requestRedirect.statusCode}' 301

source /questions/_shared/learn.sh
check "It listens for old.example.com" is gw33 httproutes.gateway.networking.k8s.io/moved '{.spec.hostnames[0]}' 'old.example.com'
check "It redirects to new.example.com" is gw33 httproutes.gateway.networking.k8s.io/moved '{.spec.rules[0].filters[0].requestRedirect.hostname}' 'new.example.com'
check "With status 301" is gw33 httproutes.gateway.networking.k8s.io/moved '{.spec.rules[0].filters[0].requestRedirect.statusCode}' '301'

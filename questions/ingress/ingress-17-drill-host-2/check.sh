source /questions/_shared/learn.sh
check "Host is right" is drins17 ingress/api '{.spec.rules[0].host}' 'api.example.com'
check "Port is 8080" is drins17 ingress/api '{.spec.rules[0].http.paths[0].backend.service.port.number}' '8080'

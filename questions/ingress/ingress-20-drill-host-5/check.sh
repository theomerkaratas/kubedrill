source /questions/_shared/learn.sh
check "Host is right" is drins20 ingress/docs '{.spec.rules[0].host}' 'docs.example.com'
check "Port is 8000" is drins20 ingress/docs '{.spec.rules[0].http.paths[0].backend.service.port.number}' '8000'

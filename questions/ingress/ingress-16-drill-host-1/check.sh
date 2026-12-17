source /questions/_shared/learn.sh
check "Host is right" is drins16 ingress/shop '{.spec.rules[0].host}' 'shop.example.com'
check "Port is 80" is drins16 ingress/shop '{.spec.rules[0].http.paths[0].backend.service.port.number}' '80'

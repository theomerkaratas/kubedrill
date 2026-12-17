source /questions/_shared/learn.sh
check "Host is right" is drins19 ingress/grafana '{.spec.rules[0].host}' 'grafana.example.com'
check "Port is 3001" is drins19 ingress/grafana '{.spec.rules[0].http.paths[0].backend.service.port.number}' '3001'

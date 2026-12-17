source /questions/_shared/learn.sh
check "The backend port is referenced by name" is ig14 ingress/named '{.spec.rules[0].http.paths[0].backend.service.port.name}' 'http'

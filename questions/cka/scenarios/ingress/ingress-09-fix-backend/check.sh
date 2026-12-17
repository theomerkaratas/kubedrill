source /questions/_shared/learn.sh
check "Backend is Service storefront" is ig09 ingress/store '{.spec.rules[0].http.paths[0].backend.service.name}' storefront
check "Backend port is 8080" is ig09 ingress/store '{.spec.rules[0].http.paths[0].backend.service.port.number}' 8080

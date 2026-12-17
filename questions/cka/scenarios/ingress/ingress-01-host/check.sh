source /questions/_shared/learn.sh
check "Host is shop.example.com" is ig01 ingress/shop '{.spec.rules[0].host}' shop.example.com
check "Path type is Prefix" is ig01 ingress/shop '{.spec.rules[0].http.paths[0].pathType}' Prefix
check "Backend is Service shop:80" is ig01 ingress/shop '{.spec.rules[0].http.paths[0].backend.service.name}:{.spec.rules[0].http.paths[0].backend.service.port.number}' shop:80

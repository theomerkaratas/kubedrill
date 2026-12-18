source /questions/_shared/exam.sh
eq "Ingress class is nginx" ckad-ingress-create ingress/main '{.spec.ingressClassName}' nginx
eq "Host is shop.example.com" ckad-ingress-create ingress/main '{.spec.rules[0].host}' shop.example.com
eq "/web goes to web:80" ckad-ingress-create ingress/main '{.spec.rules[0].http.paths[?(@.path=="/web")].backend.service.name}:{.spec.rules[0].http.paths[?(@.path=="/web")].backend.service.port.number}' web:80
eq "/api goes to api:8080" ckad-ingress-create ingress/main '{.spec.rules[0].http.paths[?(@.path=="/api")].backend.service.name}:{.spec.rules[0].http.paths[?(@.path=="/api")].backend.service.port.number}' api:8080
eq "/web is a Prefix path" ckad-ingress-create ingress/main '{.spec.rules[0].http.paths[?(@.path=="/web")].pathType}' Prefix
eq "/api is a Prefix path" ckad-ingress-create ingress/main '{.spec.rules[0].http.paths[?(@.path=="/api")].pathType}' Prefix

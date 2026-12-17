source /questions/_shared/exam.sh
I=ingress/storefront
P='{.spec.rules[0].http.paths[0]'
eq "Class is nginx" g-shop $I '{.spec.ingressClassName}' nginx
eq "Host is shop.kubedrill.localhost" g-shop $I '{.spec.rules[0].host}' shop.kubedrill.localhost
eq "Path is /" g-shop $I "$P.path}" /
eq "pathType is Prefix" g-shop $I "$P.pathType}" Prefix
eq "Backend is storefront-svc" g-shop $I "$P.backend.service.name}" storefront-svc
eq "Backend port is 80" g-shop $I "$P.backend.service.port.number}" 80

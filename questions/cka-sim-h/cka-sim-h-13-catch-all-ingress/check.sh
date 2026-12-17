source /questions/_shared/exam.sh
I=ingress/gallery-ing
P='{.spec.rules[0].http.paths[0]'
eq "Class is h-nginx" h-gallery $I '{.spec.ingressClassName}' h-nginx
eq "Path is /" h-gallery $I "$P.path}" /
eq "pathType is Prefix" h-gallery $I "$P.pathType}" Prefix
eq "Backend is gallery-svc" h-gallery $I "$P.backend.service.name}" gallery-svc
eq "Port 80" h-gallery $I "$P.backend.service.port.number}" 80
eq "ssl-redirect is false" h-gallery $I '{.metadata.annotations.nginx\.ingress\.kubernetes\.io/ssl-redirect}' false
eq "No host is set" h-gallery $I '{.spec.rules[0].host}' ''

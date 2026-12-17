source /questions/_shared/exam.sh
I=ingress/menu-site-ing
P='{.spec.rules[0].http.paths[0]'
eq "Path is /" l-menu $I "$P.path}" /
eq "pathType is Prefix" l-menu $I "$P.pathType}" Prefix
eq "Backend is menu-site-svc" l-menu $I "$P.backend.service.name}" menu-site-svc
eq "Port 80" l-menu $I "$P.backend.service.port.number}" 80
eq "No host is set" l-menu $I '{.spec.rules[0].host}' ''

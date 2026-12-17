source /questions/_shared/exam.sh
I=ingress/docs
eq "Class is nginx" f-docs $I '{.spec.ingressClassName}' nginx
like "TLS uses docs-tls" f-docs $I '{.spec.tls[*].secretName}' docs-tls
like "TLS covers the host" f-docs $I '{.spec.tls[*].hosts[*]}' docs.kubedrill.localhost
eq "/api goes to port 8080" f-docs $I '{.spec.rules[*].http.paths[?(/course/sim-f/15.path=="/api")].backend.service.port.number}' 8080
eq "/api goes to docs-api" f-docs $I '{.spec.rules[*].http.paths[?(/course/sim-f/15.path=="/api")].backend.service.name}' docs-api
eq "/ goes to docs-site" f-docs $I '{.spec.rules[*].http.paths[?(/course/sim-f/15.path=="/")].backend.service.name}' docs-site

source /questions/_shared/exam.sh
eq "Exact" ingress-37 ingress/health '{.spec.rules[0].http.paths[0].pathType}' Exact
eq "Path" ingress-37 ingress/health '{.spec.rules[0].http.paths[0].path}' /healthz
eq "Port" ingress-37 ingress/health '{.spec.rules[0].http.paths[0].backend.service.port.number}' 8081

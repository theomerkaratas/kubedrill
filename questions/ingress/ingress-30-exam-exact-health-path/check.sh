source /questions/_shared/exam.sh
eq "Exact" ix-health ingress/probe '{.spec.rules[0].http.paths[0].pathType}' Exact
eq "Path" ix-health ingress/probe '{.spec.rules[0].http.paths[0].path}' /healthz
eq "Port 9000" ix-health ingress/probe '{.spec.rules[0].http.paths[0].backend.service.port.number}' 9000

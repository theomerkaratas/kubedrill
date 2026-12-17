source /questions/_shared/exam.sh
eq "Backend port is 8088" ingress-40 ingress/store '{.spec.rules[0].http.paths[0].backend.service.port.number}' 8088
eq "The Service is unchanged" ingress-40 svc/store '{.spec.ports[0].port}' 8088

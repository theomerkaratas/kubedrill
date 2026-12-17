source /questions/_shared/exam.sh
eq "The backend is docs-web" e-docs ingress/docs '{.spec.rules[0].http.paths[0].backend.service.name}' docs-web
eq "On port 8080" e-docs ingress/docs '{.spec.rules[0].http.paths[0].backend.service.port.number}' 8080
eq "The Service was not changed" e-docs svc/docs-web '{.spec.ports[0].port}' 8080

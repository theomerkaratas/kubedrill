source /questions/_shared/exam.sh
eq "Backend Service is web" ckad-ingress-fix ingress/site '{.spec.rules[0].http.paths[0].backend.service.name}' web
eq "Backend port is 80" ckad-ingress-fix ingress/site '{.spec.rules[0].http.paths[0].backend.service.port.number}' 80
eq "The host is unchanged" ckad-ingress-fix ingress/site '{.spec.rules[0].host}' site.example.com
eq "The Service is unchanged" ckad-ingress-fix svc/web '{.spec.ports[0].port}' 80

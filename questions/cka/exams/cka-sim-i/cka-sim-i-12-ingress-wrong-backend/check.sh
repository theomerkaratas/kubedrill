source /questions/_shared/exam.sh
I=ingress/tickets-ing
P='{.spec.rules[0].http.paths[0].backend.service'
eq "Host is unchanged" i-tickets $I '{.spec.rules[0].host}' tickets.kubedrill.localhost
eq "Backend is tickets-svc" i-tickets $I "$P.name}" tickets-svc
eq "Port is 3000" i-tickets $I "$P.port.number}" 3000

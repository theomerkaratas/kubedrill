source /questions/_shared/exam.sh
eq "Names" services-44 svc/svc2 '{.spec.ports[*].name}' 'http metrics'
eq "Ports" services-44 svc/svc2 '{.spec.ports[*].port}' '80 9113'

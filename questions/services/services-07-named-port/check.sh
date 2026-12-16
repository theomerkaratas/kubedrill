source /questions/_shared/learn.sh
check "targetPort is the name http" is sv07 service/api '{.spec.ports[0].targetPort}' http
check "The Service listens on 80" is sv07 service/api '{.spec.ports[0].port}' 80

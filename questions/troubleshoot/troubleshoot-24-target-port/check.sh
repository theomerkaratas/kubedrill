source /questions/_shared/learn.sh
check "targetPort is 80" is ts24 service/web '{.spec.ports[0].targetPort}' '80'
check "The Service still listens on 80" is ts24 service/web '{.spec.ports[0].port}' '80'

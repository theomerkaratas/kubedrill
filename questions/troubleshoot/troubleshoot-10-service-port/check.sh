source /questions/_shared/troubleshoot.sh
check "The Service forwards to port 80" is ts-auth service/login '{.spec.ports[0].targetPort}' 80
check "http://login answers from inside the Namespace" reaches ts-auth http://login

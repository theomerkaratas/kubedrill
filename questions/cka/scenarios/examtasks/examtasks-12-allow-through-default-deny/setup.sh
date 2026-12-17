source /questions/_shared/constraint.sh
source /questions/_shared/netpol.sh
fresh_ns fintech
pod fintech frontend 'app: frontend' 8081
pod fintech intern 'app: intern' 8082
pod fintech api 'app: api' 8080 9090
wait_pods fintech
default_deny fintech
freeze t12 networkpolicy/default-deny-ingress fintech '{.metadata.uid} {.spec}'

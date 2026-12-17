source /questions/_shared/constraint.sh
source /questions/_shared/netpol.sh
check "frontend reaches api:8080" allowed fintech/frontend fintech/api 8080
check "intern cannot reach api:8080" blocked fintech/intern fintech/api 8080
check "api:9090 stays closed" blocked fintech/frontend fintech/api 9090
frozen "default-deny-ingress was not touched" t12 networkpolicy/default-deny-ingress fintech '{.metadata.uid} {.spec}'

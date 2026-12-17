source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
check "Policy no-ingress exists" exists drnel40 no-ingress
check "client cannot reach server" blocked drnel40/client drnel40/server 9090

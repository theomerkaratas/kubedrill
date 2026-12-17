source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
named() { kubectl -n np26 get networkpolicy -o jsonpath='{.items[*].spec.ingress[*].ports[*].port}' | grep -qw public; }
check "A policy uses the port name" named
check "client can reach api on port 8081" allowed np26/client np26/api 8081
check "client cannot reach api on port 9999" blocked np26/client np26/api 9999

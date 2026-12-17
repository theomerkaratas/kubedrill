source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
check "default-deny-ingress is still there" exists np17 default-deny-ingress
check "client can reach web on port 80" allowed np17/client np17/web 80
check "client cannot reach db on port 80" blocked np17/client np17/db 80

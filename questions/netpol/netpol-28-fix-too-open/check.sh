source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
check "client can reach db on port 80" allowed np28/client np28/db 80
check "stranger cannot reach db on port 80" blocked np28/stranger np28/db 80

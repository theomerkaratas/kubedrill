source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
check "client cannot reach db on port 80" blocked np16/client np16/db 80
check "client can reach web on port 80" allowed np16/client np16/web 80

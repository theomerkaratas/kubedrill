source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
check "Policy deny-all exists" exists drnel36 deny-all
check "client cannot reach server" blocked drnel36/client drnel36/server 80

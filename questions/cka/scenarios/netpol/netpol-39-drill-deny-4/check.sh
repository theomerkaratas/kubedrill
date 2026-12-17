source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
check "Policy closed exists" exists drnel39 closed
check "client cannot reach server" blocked drnel39/client drnel39/server 5000

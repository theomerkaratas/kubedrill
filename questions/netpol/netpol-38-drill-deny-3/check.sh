source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
check "Policy default-deny exists" exists drnel38 default-deny
check "client cannot reach server" blocked drnel38/client drnel38/server 3000

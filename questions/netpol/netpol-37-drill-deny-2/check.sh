source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
check "Policy lockdown exists" exists drnel37 lockdown
check "client cannot reach server" blocked drnel37/client drnel37/server 8080

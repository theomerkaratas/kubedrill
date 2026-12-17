source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
check "client can reach store" allowed np30/client np30-data/store 80
check "client cannot reach local on port 80" blocked np30/client np30/local 80

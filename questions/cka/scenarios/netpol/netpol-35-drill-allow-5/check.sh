source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
check "job can reach store" allowed drnel35/job drnel35/store 7000
check "guest cannot reach store" blocked drnel35/guest drnel35/store 7000

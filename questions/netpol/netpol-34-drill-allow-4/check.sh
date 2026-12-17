source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
check "front can reach auth" allowed drnel34/front drnel34/auth 9000
check "probe cannot reach auth" blocked drnel34/probe drnel34/auth 9000

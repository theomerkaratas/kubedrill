source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
check "web can reach api" allowed drnel31/web drnel31/api 8080
check "test cannot reach api" blocked drnel31/test drnel31/api 8080

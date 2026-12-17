source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
check "client can reach api on port 8080" allowed np25/client np25/api 8080
check "client can reach api on port 9090" allowed np25/client np25/api 9090
check "client cannot reach api on port 9999" blocked np25/client np25/api 9999

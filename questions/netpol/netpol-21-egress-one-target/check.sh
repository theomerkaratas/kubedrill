source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
check "client can reach api on port 8080" allowed np21/client np21/api 8080
check "client cannot reach other on port 80" blocked np21/client np21/other 80

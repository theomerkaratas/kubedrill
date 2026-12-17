source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
check "client can reach api on port 8080" allowed np27/client np27/api 8080
check "stranger cannot reach api on port 8080" blocked np27/stranger np27/api 8080

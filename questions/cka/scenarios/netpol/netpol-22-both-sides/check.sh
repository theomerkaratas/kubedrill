source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
check "The deny-all policy is still there" exists np22 existing
check "client can reach api on port 8080" allowed np22/client np22/api 8080
check "api cannot reach client on port 80" blocked np22/api np22/client 80

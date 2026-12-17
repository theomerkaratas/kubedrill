source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
check "staff can reach api on port 80" allowed np20/staff np20/api 80
check "bot can reach api on port 80" allowed np20/bot np20/api 80
check "visitor cannot reach api on port 80" blocked np20/visitor np20/api 80

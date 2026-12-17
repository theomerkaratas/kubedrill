source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
check "client can reach web on port 80" allowed np23/client np23/web 80
check "outsider cannot reach web" blocked np23-ext/outsider np23/web 80

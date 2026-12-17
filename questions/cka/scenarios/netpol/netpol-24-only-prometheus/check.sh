source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
check "prom can reach api" allowed np24-mon/prom np24/api 9100
check "shell in the same Namespace cannot" blocked np24-mon/shell np24/api 9100

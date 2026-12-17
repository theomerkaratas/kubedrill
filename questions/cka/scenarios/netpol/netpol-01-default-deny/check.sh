source /questions/_shared/netpol.sh
check "NetworkPolicy deny-ingress exists in np-bank" exists np-bank deny-ingress
check "web cannot reach api" blocked np-bank/web np-bank/api 80
check "api cannot reach web" blocked np-bank/api np-bank/web 80
check "Pods from other Namespaces cannot reach api" blocked np-bank-ext/partner np-bank/api 80
check "Outgoing traffic from np-bank still works" allowed np-bank/web np-bank-ext/partner 80

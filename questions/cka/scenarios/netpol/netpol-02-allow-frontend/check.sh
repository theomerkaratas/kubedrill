source /questions/_shared/netpol.sh
check "The default-deny-ingress policy is still in place" exists np-shop default-deny-ingress
check "NetworkPolicy allow-frontend exists" exists np-shop allow-frontend
check "frontend can reach backend on port 80" allowed np-shop/frontend np-shop/backend 80
check "intruder cannot reach backend" blocked np-shop/intruder np-shop/backend 80
check "frontend is still closed for incoming traffic" blocked np-shop/intruder np-shop/frontend 80

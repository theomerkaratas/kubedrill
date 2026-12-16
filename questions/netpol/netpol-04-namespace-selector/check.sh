source /questions/_shared/netpol.sh
check "NetworkPolicy allow-payments exists" exists np-data allow-payments
check "Pods in np-checkout can reach db on port 5432" allowed np-checkout/client np-data/db 5432
check "Pods in np-marketing cannot reach db" blocked np-marketing/client np-data/db 5432
check "Other Pods in np-data cannot reach db" blocked np-data/local np-data/db 5432
check "The default-deny-ingress policy is still in place" exists np-data default-deny-ingress

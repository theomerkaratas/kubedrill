source /questions/_shared/netpol.sh
check "NetworkPolicy collector-ingress exists" exists np-metrics collector-ingress
check "dashboard can reach collector on port 8080" allowed np-metrics/dashboard np-metrics/collector 8080
check "dashboard cannot reach collector on port 9090" blocked np-metrics/dashboard np-metrics/collector 9090
check "other cannot reach collector on port 8080" blocked np-metrics/other np-metrics/collector 8080
check "Other Pods in the Namespace are not restricted" allowed np-metrics/other np-metrics/dashboard 80

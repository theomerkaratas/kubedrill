source /questions/_shared/netpol.sh
fresh_ns np-metrics
pod np-metrics collector "app: collector" 8080 9090
pod np-metrics dashboard "app: dashboard" 80
pod np-metrics other "app: other" 80
wait_pods np-metrics

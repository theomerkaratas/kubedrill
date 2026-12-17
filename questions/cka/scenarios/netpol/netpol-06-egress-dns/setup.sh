source /questions/_shared/netpol.sh
fresh_ns np-jobs
pod np-jobs worker "app: worker" 80
pod np-jobs cache "app: cache" 6379
pod np-jobs billing "app: billing" 80
wait_pods np-jobs

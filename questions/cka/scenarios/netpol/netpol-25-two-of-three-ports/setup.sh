source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
fresh_ns np25
fresh_dir /course/np25
pod np25 client "app: client" 80
pod np25 api "app: api" 8080 9090 9999
wait_pods np25

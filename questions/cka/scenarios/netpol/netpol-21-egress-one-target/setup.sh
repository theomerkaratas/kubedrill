source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
fresh_ns np21
fresh_dir /course/np21
pod np21 client "app: client" 80
pod np21 api "app: api" 8080
pod np21 other "app: other" 80
wait_pods np21

source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
fresh_ns np30
fresh_dir /course/np30
fresh_ns np30-data
pod np30 client "app: client" 80
pod np30 local "app: local" 80
pod np30-data store "app: store" 80
wait_pods np30 np30-data

source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
fresh_ns drnel39
fresh_dir /course/drnel39
pod drnel39 client "app: client" 80
pod drnel39 server "app: server" 5000
wait_pods drnel39

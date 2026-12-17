source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
fresh_ns drnel36
fresh_dir /course/drnel36
pod drnel36 client "app: client" 80
pod drnel36 server "app: server" 80
wait_pods drnel36

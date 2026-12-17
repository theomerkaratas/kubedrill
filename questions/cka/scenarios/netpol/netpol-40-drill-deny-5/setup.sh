source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
fresh_ns drnel40
fresh_dir /course/drnel40
pod drnel40 client "app: client" 80
pod drnel40 server "app: server" 9090
wait_pods drnel40

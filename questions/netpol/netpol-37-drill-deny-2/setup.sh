source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
fresh_ns drnel37
fresh_dir /course/drnel37
pod drnel37 client "app: client" 80
pod drnel37 server "app: server" 8080
wait_pods drnel37

source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
fresh_ns drnel38
fresh_dir /course/drnel38
pod drnel38 client "app: client" 80
pod drnel38 server "app: server" 3000
wait_pods drnel38

source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
fresh_ns drnel35
fresh_dir /course/drnel35
pod drnel35 job "app: job" 80
pod drnel35 store "app: store" 7000
pod drnel35 guest "app: guest" 80
wait_pods drnel35

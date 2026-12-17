source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
fresh_ns drnel33
fresh_dir /course/drnel33
pod drnel33 worker "app: worker" 80
pod drnel33 cache "app: cache" 6379
pod drnel33 shell "app: shell" 80
wait_pods drnel33

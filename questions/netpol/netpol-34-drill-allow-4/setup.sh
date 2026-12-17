source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
fresh_ns drnel34
fresh_dir /course/drnel34
pod drnel34 front "app: front" 80
pod drnel34 auth "app: auth" 9000
pod drnel34 probe "app: probe" 80
wait_pods drnel34

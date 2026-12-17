source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
fresh_ns drnel31
fresh_dir /course/drnel31
pod drnel31 web "app: web" 80
pod drnel31 api "app: api" 8080
pod drnel31 test "app: test" 80
wait_pods drnel31

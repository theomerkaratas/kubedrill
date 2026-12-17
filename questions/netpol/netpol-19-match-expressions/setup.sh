source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
fresh_ns np19
fresh_dir /course/np19
pod np19 api "app: api" 80
pod np19 one "env: staging" 80
pod np19 two "env: qa" 80
pod np19 three "env: dev" 80
wait_pods np19

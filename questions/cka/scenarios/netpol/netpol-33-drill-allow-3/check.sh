source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
check "worker can reach cache" allowed drnel33/worker drnel33/cache 6379
check "shell cannot reach cache" blocked drnel33/shell drnel33/cache 6379

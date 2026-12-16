source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'grep -Eq -- "is healthy" /course/et14/health.txt'; }
check "health.txt says etcd is healthy" t1

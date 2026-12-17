source /questions/_shared/learn.sh
t1() { on "$CONTROLPLANE" 'grep -Eq -- "kind: InitConfiguration" /course/ax25/init.yaml'; }
check "init.yaml has an InitConfiguration" t1
t2() { on "$CONTROLPLANE" 'grep -Eq -- "kind: ClusterConfiguration" /course/ax25/init.yaml'; }
check "init.yaml has a ClusterConfiguration" t2

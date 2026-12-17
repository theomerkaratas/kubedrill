source /questions/_shared/learn.sh
t1() { kubectl get nodes -l kubedrill.io/team=payments -o name | grep -qx node/cka-worker; }
check "The label is set" t1

source /questions/_shared/learn.sh
t1() { [ "$(kubectl -n drscg17 get pod app -o go-template='{{index .spec.nodeSelector "kubedrill.io/zone"}}')" = west ]; }
check "The nodeSelector is set" t1

source /questions/_shared/learn.sh
t1() { [ "$(kubectl -n drscg18 get pod app -o go-template='{{index .spec.nodeSelector "kubedrill.io/team"}}')" = search ]; }
check "The nodeSelector is set" t1

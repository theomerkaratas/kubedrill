source /questions/_shared/learn.sh
t1() { [ "$(kubectl -n drscg20 get pod app -o go-template='{{index .spec.nodeSelector "kubedrill.io/env"}}')" = lab ]; }
check "The nodeSelector is set" t1

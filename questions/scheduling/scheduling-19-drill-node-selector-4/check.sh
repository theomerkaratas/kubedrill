source /questions/_shared/learn.sh
t1() { [ "$(kubectl -n drscg19 get pod app -o go-template='{{index .spec.nodeSelector "kubedrill.io/cpu"}}')" = fast ]; }
check "The nodeSelector is set" t1

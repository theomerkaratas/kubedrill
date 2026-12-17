source /questions/_shared/learn.sh
t1() { [ "$(kubectl -n drscg16 get pod app -o go-template='{{index .spec.nodeSelector "kubedrill.io/disk"}}')" = nvme ]; }
check "The nodeSelector is set" t1

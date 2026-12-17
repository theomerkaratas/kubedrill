source /questions/_shared/learn.sh
t1() { kubectl -n drscg23 get pod app -o jsonpath='{range .spec.tolerations[*]}{.key}={.value}:{.effect}{"\n"}{end}' | grep -qx "kubedrill.io/owner=data:NoSchedule"; }
check "The toleration is set" t1

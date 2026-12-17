source /questions/_shared/learn.sh
t1() { kubectl -n drscg21 get pod app -o jsonpath='{range .spec.tolerations[*]}{.key}={.value}:{.effect}{"\n"}{end}' | grep -qx "kubedrill.io/dedicated=web:NoSchedule"; }
check "The toleration is set" t1

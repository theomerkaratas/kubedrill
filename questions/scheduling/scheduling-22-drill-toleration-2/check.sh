source /questions/_shared/learn.sh
t1() { kubectl -n drscg22 get pod app -o jsonpath='{range .spec.tolerations[*]}{.key}={.value}:{.effect}{"\n"}{end}' | grep -qx "kubedrill.io/pool=gpu:NoSchedule"; }
check "The toleration is set" t1

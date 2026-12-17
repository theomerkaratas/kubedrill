source /questions/_shared/learn.sh
t1() { kubectl get node cka-worker -o jsonpath='{range .spec.taints[*]}{.key}={.value}:{.effect}{"\n"}{end}' | grep -qx "kubedrill.io/maintenance=soon:PreferNoSchedule"; }
check "The taint is set" t1

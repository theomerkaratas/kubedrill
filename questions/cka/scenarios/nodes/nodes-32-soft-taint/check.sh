source /questions/_shared/exam.sh
run "The taint is set" 'kubectl get node cka-worker -o jsonpath="{range .spec.taints[*]}{.key}={.value}:{.effect} {end}" | grep -q "kubedrill.io/noisy-32=true:PreferNoSchedule"'

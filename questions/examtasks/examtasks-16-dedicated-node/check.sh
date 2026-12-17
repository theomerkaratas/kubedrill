source /questions/_shared/constraint.sh
run "The taint is still on cka-worker" 'kubectl get node cka-worker -o jsonpath="{range .spec.taints[*]}{.key}={.value}:{.effect} {end}" | grep -q "kubedrill.io/dedicated=batch:NoSchedule"'
up "encoder is running" render deploy/encoder
soon "Its Pod is on cka-worker" 'kubectl -n render get pods -l app=encoder --field-selector=status.phase=Running -o jsonpath="{.items[*].spec.nodeName}" | grep -q cka-worker'

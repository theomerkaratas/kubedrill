source /questions/_shared/exam.sh
soon "All 3 Pods are ready" '[ "$(kubectl -n g-orders get deploy orders-api -o jsonpath="{.status.readyReplicas}")" = 3 ]'
eq "CPU limit is unchanged" g-orders deploy/orders-api '{.spec.template.spec.containers[0].resources.limits.cpu}' 400m
eq "Memory limit is unchanged" g-orders deploy/orders-api '{.spec.template.spec.containers[0].resources.limits.memory}' 400Mi
eq "Quota: CPU requests unchanged" g-orders quota/cpu-mem-quota '{.spec.hard.requests\.cpu}' 600m
eq "Quota: memory requests unchanged" g-orders quota/cpu-mem-quota '{.spec.hard.requests\.memory}' 600Mi

source /questions/_shared/exam.sh
soon "All 4 Pods are ready" '[ "$(kubectl -n i-search get deploy search-api -o jsonpath="{.status.readyReplicas}")" = 4 ]'
eq "CPU limit is unchanged" i-search deploy/search-api '{.spec.template.spec.containers[0].resources.limits.cpu}' 350m
eq "Memory limit is unchanged" i-search deploy/search-api '{.spec.template.spec.containers[0].resources.limits.memory}' 350Mi
eq "Quota: CPU requests unchanged" i-search quota/i-search-quota '{.spec.hard.requests\.cpu}' 400m
eq "Quota: memory requests unchanged" i-search quota/i-search-quota '{.spec.hard.requests\.memory}' 512Mi

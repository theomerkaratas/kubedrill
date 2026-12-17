source /questions/_shared/exam.sh
eq "The memory request is 120Mi" j-warm pod/cache-warmer '{.spec.containers[0].resources.requests.memory}' 120Mi
soon "The Pod is running" '[ "$(kubectl -n j-warm get pod cache-warmer -o jsonpath="{.status.phase}")" = Running ]'

source /questions/_shared/learn.sh
check "PriorityClass kubedrill-critical has value 90000" [ "$(kubectl get priorityclass kubedrill-critical -o jsonpath='{.value}')" = 90000 ]
check "Deployment web uses it" is sc05 deployment/web '{.spec.template.spec.priorityClassName}' kubedrill-critical
check "The Deployment rolled out" kubectl -n sc05 rollout status deploy/web --timeout=90s

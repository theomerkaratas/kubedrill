source /questions/_shared/learn.sh
check "Deployment web uses ServiceAccount bot" is rb08 deployment/web '{.spec.template.spec.serviceAccountName}' bot
check "The Deployment rolled out" kubectl -n rb08 rollout status deploy/web --timeout=90s

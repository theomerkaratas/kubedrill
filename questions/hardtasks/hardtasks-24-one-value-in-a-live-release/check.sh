source /questions/_shared/constraint.sh
eq "3 replicas" hard-helm deploy/status-page-hello '{.spec.replicas}' 3
run "Helm knows about the 3 replicas" 'helm get values status-page -n hard-helm -o json | jq -e ".replicas == 3"'
eq "The message survived" hard-helm configmap/status-page-hello '{.data.message}' maintenance-window
eq "The image tag survived" hard-helm deploy/status-page-hello '{.spec.template.spec.containers[0].image}' nginx:1.29-alpine
run "revision has the current revision" '[ -s /course/hard/24/revision ] && [ "$(tr -d "[:space:]" < /course/hard/24/revision)" = "$(helm list -n hard-helm -o json | jq -r ".[0].revision")" ]'

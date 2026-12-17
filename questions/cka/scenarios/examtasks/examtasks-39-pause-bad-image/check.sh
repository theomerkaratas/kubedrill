source /questions/_shared/exam.sh
eq "Image is the working one" examtasks-39 deploy/shop '{.spec.template.spec.containers[0].image}' nginx:1.27-alpine
soon "3 Pods are ready" '[ "$(kubectl -n examtasks-39 get deploy shop -o jsonpath="{.status.readyReplicas}")" = 3 ]'

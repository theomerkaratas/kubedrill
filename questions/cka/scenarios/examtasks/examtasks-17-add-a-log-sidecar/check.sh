source /questions/_shared/constraint.sh
up "processor is running" orders deploy/processor
soon "kubectl logs on log-tail shows the orders" 'kubectl -n orders logs deploy/processor -c log-tail --tail=5 | grep -q "order received"'
frozen "Container main and the volumes are unchanged" t17 deploy/processor orders '{.metadata.uid} {.spec.template.spec.containers[?(@.name=="main")]} {.spec.template.spec.volumes}'

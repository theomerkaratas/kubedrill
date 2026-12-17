source /questions/_shared/constraint.sh
eq "The probe is an HTTP check on /" search deploy/indexer '{.spec.template.spec.containers[0].livenessProbe.httpGet.path}' /
like "The probe checks the port nginx serves on" search deploy/indexer '{.spec.template.spec.containers[0].livenessProbe.httpGet.port}' '^80$'
up "indexer is running" search deploy/indexer
frozen "Image and replicas are unchanged" t06 deploy/indexer search '{.metadata.uid} {.spec.replicas} {.spec.template.spec.containers[*].image}'

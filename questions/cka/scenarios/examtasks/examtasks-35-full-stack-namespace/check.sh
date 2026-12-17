source /questions/_shared/exam.sh
eq "The Namespace is labelled env=staging" default namespace/team-pegasus '{.metadata.labels.env}' staging
eq "Quota: 5 Pods" team-pegasus quota/team '{.spec.hard.pods}' 5
eq "Quota: 1Gi memory requests" team-pegasus quota/team '{.spec.hard.requests\.memory}' 1Gi
eq "3 replicas are ready" team-pegasus deploy/shop '{.status.readyReplicas}' 3
soon "The Pods see MODE=staging" '[ "$(kubectl -n team-pegasus exec deploy/shop -- printenv MODE)" = staging ]'
eq "Each Pod requests 128Mi" team-pegasus deploy/shop '{.spec.template.spec.containers[0].resources.requests.memory}' 128Mi
eq "Service shop is a NodePort" team-pegasus svc/shop '{.spec.type}' NodePort
eq "... on 31880" team-pegasus svc/shop '{.spec.ports[0].nodePort}' 31880

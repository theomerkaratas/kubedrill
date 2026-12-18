source /questions/_shared/constraint.sh
up "api is fully rolled out" harder-01 deploy/api
eq "All 3 Pods are ready" harder-01 deploy/api '{.status.readyReplicas}' 3
frozen "The ResourceQuota was not changed" h01q resourcequota/team harder-01 '{.spec.hard}'
frozen "The Deployment was not recreated and still has 3 replicas" h01d deploy/api harder-01 '{.metadata.uid} {.spec.replicas}'

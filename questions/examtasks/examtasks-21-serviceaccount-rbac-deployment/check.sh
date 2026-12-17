source /questions/_shared/exam.sh
as='--as=system:serviceaccount:team-atlas:inventory'
run "It can list pods" "kubectl auth can-i list pods -n team-atlas $as"
run "It can watch deployments" "kubectl auth can-i watch deployments.apps -n team-atlas $as"
run "It cannot delete pods" "kubectl -n team-atlas get sa inventory >/dev/null && ! kubectl auth can-i delete pods -n team-atlas $as"
run "It cannot read secrets" "kubectl -n team-atlas get sa inventory >/dev/null && ! kubectl auth can-i get secrets -n team-atlas $as"
eq "The Deployment runs as inventory" team-atlas deploy/inventory-api '{.spec.template.spec.serviceAccountName}' inventory
eq "2 replicas are ready" team-atlas deploy/inventory-api '{.status.readyReplicas}' 2

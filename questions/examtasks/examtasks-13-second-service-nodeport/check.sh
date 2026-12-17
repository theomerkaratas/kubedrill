source /questions/_shared/constraint.sh
eq "handbook-external is a NodePort Service" docs-portal service/handbook-external '{.spec.type}' NodePort
eq "It uses node port 30481" docs-portal service/handbook-external '{.spec.ports[0].nodePort}' 30481
soon "nginx answers on port 30481 of the node" 'curl -fsS -m 3 http://localhost:30481 | grep -qi nginx'
frozen "Service handbook was not touched" t13s service/handbook docs-portal '{.metadata.uid} {.spec}'
frozen "Deployment handbook was not touched" t13d deploy/handbook docs-portal "$SAME_SPEC"

source /questions/_shared/constraint.sh
up "crunch is rolled out" harder-07 deploy/crunch
soon "The Pod runs on cka-worker" '[ "$(kubectl -n harder-07 get pod -l app=crunch --field-selector=status.phase=Running -o jsonpath="{.items[0].spec.nodeName}")" = cka-worker ]'
frozen "The taint and the label of the node are untouched" h07t node/cka-worker default '{.spec.taints} {.metadata.labels.kubedrill\.io/pool}'

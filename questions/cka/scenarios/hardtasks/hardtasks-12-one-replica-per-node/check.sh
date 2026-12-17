source /questions/_shared/constraint.sh
like "Anti-affinity is required, per hostname" hard-ha deploy/frontdoor '{.spec.template.spec.affinity.podAntiAffinity.requiredDuringSchedulingIgnoredDuringExecution[*].topologyKey}' kubernetes.io/hostname
up "Both replicas are running" hard-ha deploy/frontdoor
soon "They are on different nodes" '[ "$(kubectl -n hard-ha get pods -l app=frontdoor --field-selector=status.phase=Running -o jsonpath="{range .items[*]}{.spec.nodeName}{\"\\n\"}{end}" | sort -u | grep -c .)" = 2 ]'
run "The control plane taint is still there" 'kubectl get node cka-control-plane -o jsonpath="{.spec.taints[*].key}" | grep -q node-role.kubernetes.io/control-plane'
frozen "Replicas and image are unchanged" h12 deploy/frontdoor hard-ha '{.metadata.uid} {.spec.replicas} {.spec.template.spec.containers[*].image}'

source /questions/_shared/learn.sh
check "2 replicas" is project-ibex-api deployment/gatekeeper '{.spec.replicas}' '2'
check "The Deployment has label id=gatekeeper" is project-ibex-api deployment/gatekeeper '{.metadata.labels.id}' 'gatekeeper'
check "The Pods have label id=gatekeeper" is project-ibex-api deployment/gatekeeper '{.spec.template.metadata.labels.id}' 'gatekeeper'
check "Container proxy" is project-ibex-api deployment/gatekeeper '{.spec.template.spec.containers[?(@.name=="proxy")].image}' 'nginx:1-alpine'
check "Container anchor" is project-ibex-api deployment/gatekeeper '{.spec.template.spec.containers[?(@.name=="anchor")].image}' 'registry.k8s.io/pause:3.10'
check "Required anti-affinity on the hostname" is project-ibex-api deployment/gatekeeper '{.spec.template.spec.affinity.podAntiAffinity.requiredDuringSchedulingIgnoredDuringExecution[0].topologyKey}' 'kubernetes.io/hostname'
spread() { local i nodes; for i in 1 2 3 4 5 6; do nodes=$(kubectl -n project-ibex-api get pods -l id=gatekeeper --field-selector status.phase=Running -o jsonpath='{range .items[*]}{.spec.nodeName}{"\n"}{end}'); [ -n "$nodes" ] && [ -z "$(sort <<<"$nodes" | uniq -d)" ] && return 0; sleep 5; done; return 1; }
check "Pods are running, never two on the same node" spread

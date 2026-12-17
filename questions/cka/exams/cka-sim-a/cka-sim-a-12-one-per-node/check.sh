source /questions/_shared/learn.sh
check "3 replicas" is project-puma-web deployment/frontdoor '{.spec.replicas}' '3'
check "The Deployment has label id=frontdoor" is project-puma-web deployment/frontdoor '{.metadata.labels.id}' 'frontdoor'
check "The Pods have label id=frontdoor" is project-puma-web deployment/frontdoor '{.spec.template.metadata.labels.id}' 'frontdoor'
check "Container web" is project-puma-web deployment/frontdoor '{.spec.template.spec.containers[?(@.name=="web")].image}' 'nginx:1-alpine'
check "Container holder" is project-puma-web deployment/frontdoor '{.spec.template.spec.containers[?(@.name=="holder")].image}' 'registry.k8s.io/pause:3.10'
check "Required anti-affinity on the hostname" is project-puma-web deployment/frontdoor '{.spec.template.spec.affinity.podAntiAffinity.requiredDuringSchedulingIgnoredDuringExecution[0].topologyKey}' 'kubernetes.io/hostname'
spread() { local i nodes; for i in 1 2 3 4 5 6; do nodes=$(kubectl -n project-puma-web get pods -l id=frontdoor --field-selector status.phase=Running -o jsonpath='{range .items[*]}{.spec.nodeName}{"\n"}{end}'); [ -n "$nodes" ] && [ -z "$(sort <<<"$nodes" | uniq -d)" ] && return 0; sleep 5; done; return 1; }
check "Pods are running, never two on the same node" spread

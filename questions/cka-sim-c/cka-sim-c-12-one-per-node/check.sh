source /questions/_shared/learn.sh
check "4 replicas" is project-yak-web deployment/resolver '{.spec.replicas}' '4'
check "The Deployment has label id=resolver" is project-yak-web deployment/resolver '{.metadata.labels.id}' 'resolver'
check "The Pods have label id=resolver" is project-yak-web deployment/resolver '{.spec.template.metadata.labels.id}' 'resolver'
check "Container server" is project-yak-web deployment/resolver '{.spec.template.spec.containers[?(@.name=="server")].image}' 'nginx:1-alpine'
check "Container sidekick" is project-yak-web deployment/resolver '{.spec.template.spec.containers[?(@.name=="sidekick")].image}' 'registry.k8s.io/pause:3.10'
check "Required anti-affinity on the hostname" is project-yak-web deployment/resolver '{.spec.template.spec.affinity.podAntiAffinity.requiredDuringSchedulingIgnoredDuringExecution[0].topologyKey}' 'kubernetes.io/hostname'
spread() { local i nodes; for i in 1 2 3 4 5 6; do nodes=$(kubectl -n project-yak-web get pods -l id=resolver --field-selector status.phase=Running -o jsonpath='{range .items[*]}{.spec.nodeName}{"\n"}{end}'); [ -n "$nodes" ] && [ -z "$(sort <<<"$nodes" | uniq -d)" ] && return 0; sleep 5; done; return 1; }
check "Pods are running, never two on the same node" spread

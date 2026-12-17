source /questions/_shared/constraint.sh
run "The manifest is in the static Pod directory" 'test -f /etc/kubernetes/manifests/edge-status.yaml'
eq "The mirror Pod is owned by the node" hard-edge pod/edge-status-cka-control-plane '{.metadata.ownerReferences[0].kind}' Node
eq "Memory request is 32Mi" hard-edge pod/edge-status-cka-control-plane '{.spec.containers[0].resources.requests.memory}' 32Mi
soon "nginx answers on node port 31733" 'curl -fsS -m 3 http://localhost:31733 | grep -qi nginx'
run "pod-name has the name from the API" 'grep -qx "edge-status-cka-control-plane" /course/hard/7/pod-name'

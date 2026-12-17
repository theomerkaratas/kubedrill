source /questions/_shared/learn.sh
check "The manifest is in the static Pod directory" on "$CONTROLPLANE" 'test -f /etc/kubernetes/manifests/node-web.yaml'
check "The mirror Pod is owned by the node" is project-mole pod/node-web-cka-control-plane '{.metadata.ownerReferences[0].kind}' 'Node'
check "CPU request is 25m" is project-mole pod/node-web-cka-control-plane '{.spec.containers[0].resources.requests.cpu}' '25m'
check "Memory request is 40Mi" is project-mole pod/node-web-cka-control-plane '{.spec.containers[0].resources.requests.memory}' '40Mi'
check "It is Ready" kubectl -n project-mole wait --for=condition=Ready pod/node-web-cka-control-plane --timeout=45s

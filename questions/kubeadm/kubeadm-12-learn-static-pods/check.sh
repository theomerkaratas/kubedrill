source /questions/_shared/learn.sh
check "The manifest is in the static Pod directory" on "$CONTROLPLANE" 'test -f /etc/kubernetes/manifests/hello-static.yaml'
check "The mirror Pod hello-static-cka-control-plane is Ready" kubectl wait --for=condition=Ready pod/hello-static-cka-control-plane --timeout=60s

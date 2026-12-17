source /questions/_shared/learn.sh
fresh_dir /course/ka12
on "$CONTROLPLANE" 'rm -f /etc/kubernetes/manifests/hello-static.yaml'
for i in $(seq 45); do [ -z "$(kubectl get pod hello-static-cka-control-plane --ignore-not-found -o name)" ] && break; sleep 2; done

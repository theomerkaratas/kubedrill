source /questions/_shared/learn.sh
fresh_ns nd01
fresh_dir /course/nd01
on "$CONTROLPLANE" 'rm -f /etc/kubernetes/manifests/nd01-web.yaml'
for i in $(seq 60); do [ -z "$(kubectl get pod nd01-web-cka-control-plane --ignore-not-found -o name)" ] && break; sleep 2; done

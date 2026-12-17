source /questions/_shared/exam.sh
fresh_ns nodes-37
on "$CONTROLPLANE" "rm -f /etc/kubernetes/manifests/nodes-37-cache.yaml"
for i in $(seq 40); do kubectl get pod nodes-37-cache-cka-control-plane >/dev/null 2>&1 || break; sleep 2; done
